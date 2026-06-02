from flask import Flask, render_template, request, redirect, session
from sqlalchemy import create_engine
from sqlalchemy import text
from types import SimpleNamespace
import pandas as pd
import os
from urllib.parse import quote_plus


app = Flask(__name__)
app.secret_key = "secret"

'''
Connects to my SQL with my Own Password I have for MySQL Workbench.
'''
from urllib.parse import quote_plus

password = quote_plus("StrongPass123!")  
engine = create_engine(f"mysql+pymysql://smartbite:{password}@127.0.0.1:3306/diet_foods")

'''
Connects all the Webpages that Danylo gave to the Project but with the Way Flask expects. This was done withe the same
way I illustrated in my Demo Project [Using Routes].
'''
from sqlalchemy import text


@app.route("/")
def index():
    return render_template("landing.html")

@app.route("/step1", methods=["GET", "POST"])
def step1():
    if request.method == "POST":
        session["goal"] = int(request.form["goal"])
        print("GOAL =", session.get("goal"))
        # 1 = lose weight, 2 = gain muscle, 3 = maintain weight, 4 = just explore
        return redirect("/step2")
    return render_template("step1.html")

@app.route("/step2", methods=["GET", "POST"])
def step2():
    if request.method == "POST":
        weight = float(request.form["weight"])
        unit = request.form.get("weight_unit", "1")  # "1" = kg, "2" = lb
        # convert lb to kg if needed
        if unit == "2":
            weight = weight / 2.2046226218

        session["weight"] = round(weight, 1)  # store as kg, round to 1st decimal place
        print("WEIGHT =", session.get("weight"))
        return redirect("/step3")
    return render_template("step2.html")


@app.route("/step3", methods=["GET", "POST"])
def step3():
    if request.method == "POST":
        weight = float(request.form["goal_weight"])
        unit = request.form.get("goal_weight_unit", "1")  # "1" = kg, "2" = lb
        if unit == "2":
            weight = weight / 2.2046226218

        session["goal_weight"] = round(weight, 1)
        print("GOAL WEIGHT =", session.get("goal_weight"))
        return redirect("/step4")
    return render_template("step3.html")

@app.route("/step4", methods=["GET", "POST"])
def step4():
    if request.method == "POST":
        value = float(request.form["height"])
        unit = request.form.get("height_unit", "1")  # 1=cm, 2=in
        if unit == "2":  # inches -> cm
            value = value * 2.54
        session["height"] = value
        print("HEIGHT =", session.get("height"))
        return redirect("/step5")
    return render_template("step4.html")

@app.route("/step5", methods=["GET", "POST"])
def step5():
    if request.method == "POST":
        session["dob_day"] = int(request.form["dob_day"])
        session["dob_month"] = int(request.form["dob_month"])
        session["dob_year"] = int(request.form["dob_year"])

        print(
            "DOB (D/M/Y):",
            session["dob_day"],
            session["dob_month"],
            session["dob_year"]
        )

        return redirect("/step6")
    return render_template("step5.html")

@app.route("/step6", methods=["GET", "POST"])
def step6():
    if request.method == "POST":
        session["sex"] = request.form["sex"]
        print("SEX:", session["sex"])
        return redirect("/result")
    return render_template("step6.html")

@app.route("/result")
def result():
    return render_template("result.html")

@app.route("/dbtest")
def dbtest():
    return render_template("dbtest.html")

from sqlalchemy import text, bindparam

def get_food_dropdown(user_id: str, meal_type_id: int, top_n: int = 5):
    """
    Returns:
      top_foods   = [(FoodID, FoodName), ...] (most picked by this user for this meal type)
      other_foods = [(FoodID, FoodName), ...] alphabetical, excluding top_foods
    """
    with engine.connect() as conn:
        # Top picks (personalised)
        top_rows = conn.execute(text("""
            SELECT f.FoodID, f.FoodName, COUNT(*) AS c
            FROM user_food_picks u
            JOIN Foods f ON f.FoodID = u.food_id
            WHERE u.user_id = :uid
              AND u.meal_type_id = :mt
            GROUP BY f.FoodID, f.FoodName
            ORDER BY c DESC, f.FoodName ASC
            LIMIT :n
        """), {"uid": user_id, "mt": meal_type_id, "n": top_n}).fetchall()

        top_foods = [(r[0], r[1]) for r in top_rows]
        top_ids = [r[0] for r in top_foods]

        # Other foods (alphabetical), for same meal type, excluding top picks
        if top_ids:
            other_rows = conn.execute(
                text("""
                    SELECT FoodID, FoodName
                    FROM Foods
                    WHERE MealTypeID = :mt
                      AND FoodID NOT IN :ids
                    ORDER BY FoodName ASC
                """).bindparams(bindparam("ids", expanding=True)),
                {"mt": meal_type_id, "ids": top_ids}
            ).fetchall()
        else:
            other_rows = conn.execute(text("""
                SELECT FoodID, FoodName
                FROM Foods
                WHERE MealTypeID = :mt
                ORDER BY FoodName ASC
            """), {"mt": meal_type_id}).fetchall()

        other_foods = [(r[0], r[1]) for r in other_rows]
        return top_foods, other_foods



@app.route("/dbtestmenu")
def dbtestmenu():
    if "user_id" not in session:
        session["user_id"] = "demo_user_1"
    user_id = session["user_id"]

    meal_type_id = request.args.get("meal_type_id", type=int)  # can be None

    with engine.connect() as conn:
        meal_types = conn.execute(text("""
            SELECT MealTypeID, MealName
            FROM Meal_Types
            ORDER BY MealTypeID
        """)).fetchall()

    if not meal_types:
        return "No meal types found."

    if meal_type_id is None:
        meal_type_id = meal_types[0][0]

    top_foods, other_foods = get_food_dropdown(user_id, meal_type_id, top_n=5)

    return render_template(
        "DBTestMenu.html",
        meal_types=meal_types,
        active_meal_type_id=meal_type_id,
        top_foods=top_foods,
        other_foods=other_foods
    )


@app.route("/pick_food", methods=["POST"])
def pick_food():
    user_id = session.get("user_id", "demo_user_1")
    meal_type_id = int(request.form["meal_type_id"])
    food_id = int(request.form["food_id"])

    with engine.begin() as conn:
        conn.execute(text("""
            INSERT INTO user_food_picks (user_id, meal_type_id, food_id)
            VALUES (:user_id, :meal_type_id, :food_id)
        """), {"user_id": user_id, "meal_type_id": meal_type_id, "food_id": food_id})

    return redirect(f"/dbtestmenu?meal_type_id={meal_type_id}")



@app.route("/landing")
def landing():
    return render_template("landing.html")

@app.route("/analytics")
def analytics():
    return render_template("analytics.html")

if __name__ == "__main__":
    app.run(debug=True)

#===========================
#     BMI CALCULATOR
#===========================
# weight in kg, height in metres
def calculatebmi(height, weight):
    bmi = weight / (height*height)
    category = "N/A"
    if bmi < 18.5:
        category = "Underweight"
    elif 18.5 <= bmi < 25:
        category = "Normal (Healthy weight)"
    elif 25 <= bmi < 30:
         category = "Overweight"
    elif 30 <= bmi < 35:
        category = "Obesity (Class I)"
    elif 35 <= bmi < 40:
        category = "Obesity (Class II)"
    else:
        category = "Extreme obesity (Class III)"
    print(f"Your BMI is {bmi:.1f}, which is considered {category}.")