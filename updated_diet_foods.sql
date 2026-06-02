DROP DATABASE IF EXISTS diet_foods;
CREATE DATABASE diet_foods;
USE diet_foods;

CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL
);

CREATE TABLE Meal_Types (
    MealTypeID INT AUTO_INCREMENT PRIMARY KEY,
    MealName VARCHAR(50) NOT NULL
);

CREATE TABLE Foods (
    FoodID INT AUTO_INCREMENT PRIMARY KEY,
    FoodName VARCHAR(100) NOT NULL,
    CategoryID INT,
    MealTypeID INT,
    ServingSize VARCHAR(50) DEFAULT '100g',
    Calories INT,
    Protein DECIMAL(5,2),
    Carbs DECIMAL(5,2),
    Fat DECIMAL(5,2),
    Sugar DECIMAL(5,2) DEFAULT 0.0,   -- grams
    Fiber DECIMAL(5,2) DEFAULT 0.0,   -- grams
    Sodium DECIMAL(6,2) DEFAULT 0.0,  -- milligrams
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    FOREIGN KEY (MealTypeID) REFERENCES Meal_Types(MealTypeID)
);

INSERT INTO Categories (CategoryName) VALUES
('Meat & Poultry'),
('Fish & Seafood'),
('Vegetables'),
('Fruits'),
('Dairy'),
('Carbohydrates'),
('Nuts & Seeds'),
('Fats & Oils'),
('Legumes');

INSERT INTO Meal_Types (MealName) VALUES
('Breakfast'),
('Lunch'),
('Dinner');

INSERT INTO Foods (FoodName, CategoryID, MealTypeID, Calories, Protein, Carbs, Fat, Sugar, Fiber, Sodium)
VALUES
('Chicken Breast', 1, 2, 165, 31, 0, 3.6, 0, 0, 74),
('Turkey Breast', 1, 2, 135, 29, 0, 1, 0, 0, 48),
('Beef Sirloin', 1, 3, 214, 26, 0, 12, 0, 0, 60),
('Ground Beef (90% lean)', 1, 3, 254, 26, 0, 17, 0, 0, 72),
('Pork Chop', 1, 3, 231, 25, 0, 14, 0, 0, 60),
('Lamb Leg', 1, 3, 206, 25, 0, 12, 0, 0, 70),
('Duck (meat only)', 1, 3, 337, 19, 0, 28, 0, 0, 63),
('Chicken Thigh', 1, 3, 209, 26, 0, 10.9, 0, 0, 82),
('Chicken Wings', 1, 3, 203, 30.5, 0, 8.1, 0, 0, 82),
('Turkey Mince (lean)', 1, 2, 150, 22, 0, 6, 0, 0, 55);

INSERT INTO Foods (FoodName, CategoryID, MealTypeID, Calories, Protein, Carbs, Fat, Sugar, Fiber, Sodium)
VALUES
('Salmon (Atlantic)', 2, 3, 208, 20, 0, 13, 0, 0, 59),
('Tuna (fresh)', 2, 2, 132, 29, 0, 1, 0, 0, 39),
('Cod', 2, 2, 82, 18, 0, 0.7, 0, 0, 54),
('Shrimp', 2, 3, 99, 24, 0.2, 0.3, 0, 0, 111),
('Sardines (in oil, drained)', 2, 3, 208, 25, 0, 11, 0, 0, 400),
('Mackerel', 2, 3, 205, 19, 0, 13.9, 0, 0, 90),
('Trout', 2, 3, 119, 20, 0, 3.5, 0, 0, 50),
('Haddock', 2, 2, 90, 20, 0, 0.6, 0, 0, 73),
('Crab', 2, 3, 97, 21, 0, 1.5, 0, 0, 378),
('Lobster', 2, 3, 89, 19, 0, 0.9, 0, 0, 423);

INSERT INTO Foods (FoodName, CategoryID, MealTypeID, Calories, Protein, Carbs, Fat, Sugar, Fiber, Sodium)
VALUES
('Broccoli', 3, 2, 34, 2.8, 6.6, 0.4, 1.7, 2.6, 33),
('Spinach', 3, 1, 23, 2.9, 3.6, 0.4, 0.4, 2.2, 79),
('Carrots', 3, 1, 41, 0.9, 10, 0.2, 4.7, 2.8, 69),
('Kale', 3, 1, 49, 4.3, 9, 0.9, 0.9, 3.6, 38),
('Peas', 3, 2, 81, 5.4, 14, 0.4, 5.7, 5.7, 5),
('Green Beans', 3, 2, 31, 1.8, 7, 0.1, 3.3, 3.4, 6),
('Bell Peppers (Red)', 3, 2, 31, 1, 6, 0.3, 4.2, 2.1, 2),
('Cucumber', 3, 2, 16, 0.7, 3.6, 0.1, 1.7, 0.5, 2),
('Cauliflower', 3, 2, 25, 2, 5, 0.3, 1.9, 2, 30),
('Sweetcorn', 3, 3, 86, 3.2, 19, 1.2, 3.2, 2.7, 15);

INSERT INTO Foods (FoodName, CategoryID, MealTypeID, Calories, Protein, Carbs, Fat, Sugar, Fiber, Sodium)
VALUES
('Apple', 4, 1, 52, 0.3, 14, 0.2, 10.4, 2.4, 1),
('Banana', 4, 1, 89, 1.1, 23, 0.3, 12.2, 2.6, 1),
('Orange', 4, 1, 47, 0.9, 12, 0.1, 9.4, 2.4, 0),
('Strawberry', 4, 1, 33, 0.7, 8, 0.3, 4.9, 2, 1),
('Blueberry', 4, 1, 57, 0.7, 14.5, 0.3, 10, 2.4, 1),
('Grapes', 4, 1, 69, 0.7, 18, 0.2, 15.5, 0.9, 2),
('Pineapple', 4, 1, 50, 0.5, 13, 0.1, 9.9, 1.4, 1),
('Mango', 4, 1, 60, 0.8, 15, 0.4, 13.7, 1.6, 1),
('Kiwi', 4, 1, 61, 1.1, 15, 0.5, 9, 3, 3),
('Pear', 4, 1, 57, 0.4, 15, 0.1, 10, 3.1, 1);

INSERT INTO Foods (FoodName, CategoryID, MealTypeID, Calories, Protein, Carbs, Fat, Sugar, Fiber, Sodium)
VALUES
('Whole Milk', 5, 1, 61, 3.2, 4.8, 3.3, 5.1, 0, 43),
('Skim Milk', 5, 1, 34, 3.4, 5, 0.1, 5.1, 0, 42),
('Yogurt (Full-fat)', 5, 1, 61, 3.5, 4.7, 3.3, 4.7, 0, 46),
('Greek Yogurt (Full-fat)', 5, 1, 97, 10, 3.6, 5.3, 3.2, 0, 36),
('Cottage Cheese', 5, 1, 98, 11.1, 3.4, 4.3, 2.7, 0, 373),
('Cheddar Cheese', 5, 2, 403, 25, 1.3, 33, 0.5, 0, 621),
('Mozzarella', 5, 3, 280, 28, 3.1, 17, 1.0, 0, 627),
('Feta Cheese', 5, 3, 264, 14.2, 4.1, 21.3, 4.0, 0, 916),
('Ricotta', 5, 1, 174, 11.3, 3, 13, 0.3, 0, 84),
('Butter', 5, 3, 717, 0.9, 0.1, 81.1, 0.1, 0, 11);

INSERT INTO Foods (FoodName, CategoryID, MealTypeID, Calories, Protein, Carbs, Fat, Sugar, Fiber, Sodium)
VALUES
('White Rice (cooked)', 6, 3, 130, 2.4, 28, 0.3, 0.1, 0.4, 1),
('Brown Rice (cooked)', 6, 3, 111, 2.6, 23, 0.9, 0.4, 1.8, 5),
('Pasta (cooked)', 6, 3, 131, 5, 25, 1.1, 0.6, 1.3, 6),
('Quinoa (cooked)', 6, 2, 120, 4.1, 21.3, 1.9, 0.9, 2.8, 7),
('Oats (dry)', 6, 1, 389, 16.9, 66.3, 6.9, 0.8, 10.6, 2),
('Bread (Whole Wheat)', 6, 1, 247, 13, 41, 4.2, 5.0, 6.8, 400),
('Potato (boiled)', 6, 3, 87, 1.9, 20.1, 0.1, 0.9, 1.8, 5),
('Sweet Potato (baked)', 6, 3, 90, 2, 21, 0.1, 6.5, 3.0, 36),
('Corn (cooked)', 6, 3, 96, 3.4, 21, 1.5, 4.5, 2.4, 15),
('Barley (cooked)', 6, 3, 123, 2.3, 28.2, 0.4, 0.8, 3.8, 3);

INSERT INTO Foods (FoodName, CategoryID, MealTypeID, Calories, Protein, Carbs, Fat, Sugar, Fiber, Sodium)
VALUES
('Almonds', 7, 1, 579, 21.2, 21.7, 49.9, 4.4, 12.5, 1),
('Walnuts', 7, 1, 654, 15.2, 13.7, 65.2, 2.6, 6.7, 2),
('Cashews', 7, 1, 553, 18.2, 30.2, 43.9, 5.9, 3.3, 12),
('Pistachios', 7, 1, 562, 20.2, 27.5, 45.3, 7.7, 10.6, 1),
('Peanuts', 7, 1, 567, 25.8, 16.1, 49.2, 4.7, 8.5, 18),
('Hazelnuts', 7, 1, 628, 14.1, 16.7, 60.8, 4.3, 9.7, 0),
('Brazil Nuts', 7, 1, 659, 14.3, 12.3, 66.4, 2.3, 7.5, 1),
('Macadamia', 7, 1, 718, 7.9, 14, 75.8, 4.6, 8.6, 2),
('Pine Nuts', 7, 1, 673, 13.7, 13.1, 68.4, 3.6, 3.7, 2),
('Chia Seeds', 7, 1, 486, 16.5, 42.1, 30.7, 0.0, 34.4, 16);

INSERT INTO Foods (FoodName, CategoryID, MealTypeID, Calories, Protein, Carbs, Fat, Sugar, Fiber, Sodium)
VALUES
('Lentils (cooked)', 9, 3, 116, 9, 20, 0.4, 1.8, 7.9, 2),
('Chickpeas (cooked)', 9, 2, 164, 8.9, 27.4, 2.6, 4.8, 7.6, 24),
('Black Beans (cooked)', 9, 3, 132, 8.9, 23.7, 0.5, 0.3, 8.7, 1),
('Kidney Beans (cooked)', 9, 3, 127, 8.7, 22.8, 0.5, 0.6, 6.4, 2),
('Navy Beans (cooked)', 9, 3, 140, 8.2, 26, 0.6, 0.3, 10.5, 2),
('Pinto Beans (cooked)', 9, 3, 143, 9, 27, 0.8, 0.6, 9.0, 1),
('Edamame', 9, 2, 121, 11.9, 8.9, 5.2, 2.2, 5.2, 6),
('Tempeh', 9, 3, 193, 20.3, 7.6, 10.8, 0.0, 1.4, 9),
('Tofu (firm)', 9, 2, 76, 8, 1.9, 4.8, 0.3, 0.3, 7),
('Split Peas (cooked)', 9, 3, 116, 8.3, 21.1, 0.4, 2.9, 8.3, 2);
SHOW TABLES;
SELECT * FROM CATEGORIES;
SELECT * FROM Foods;

