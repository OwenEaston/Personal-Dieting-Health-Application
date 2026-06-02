DROP DATABASE IF EXISTS diet_foods;
CREATE DATABASE diet_foods;
USE diet_foods;
CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL
);

CREATE TABLE Foods (
    FoodID INT AUTO_INCREMENT PRIMARY KEY,
    FoodName VARCHAR(100) NOT NULL,
    CategoryID INT,
    ServingSize VARCHAR(50) DEFAULT '100g',
    Calories INT,
    Protein DECIMAL(5,2),
    Carbs DECIMAL(5,2),
    Fat DECIMAL(5,2),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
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
INSERT INTO Foods (FoodName, CategoryID, Calories, Protein, Carbs, Fat)
VALUES
('Chicken Breast', 1, 165, 31, 0, 3.6),
('Turkey Breast', 1, 135, 29, 0, 1),
('Beef Sirloin', 1, 214, 26, 0, 12),
('Ground Beef (90% lean)', 1, 254, 26, 0, 17),
('Pork Chop', 1, 231, 25, 0, 14),
('Lamb Leg', 1, 206, 25, 0, 12),
('Duck (meat only)', 1, 337, 19, 0, 28),
('Chicken Thigh', 1, 209, 26, 0, 10.9),
('Chicken Wings', 1, 203, 30.5, 0, 8.1),
('Turkey Mince (lean)', 1, 150, 22, 0, 6);
INSERT INTO Foods (FoodName, CategoryID, Calories, Protein, Carbs, Fat)
VALUES
('Salmon (Atlantic)', 2, 208, 20, 0, 13),
('Tuna (fresh)', 2, 132, 29, 0, 1),
('Cod', 2, 82, 18, 0, 0.7),
('Shrimp', 2, 99, 24, 0.2, 0.3),
('Sardines (in oil, drained)', 2, 208, 25, 0, 11),
('Mackerel', 2, 205, 19, 0, 13.9),
('Trout', 2, 119, 20, 0, 3.5),
('Haddock', 2, 90, 20, 0, 0.6),
('Crab', 2, 97, 21, 0, 1.5),
('Lobster', 2, 89, 19, 0, 0.9);
INSERT INTO Foods (FoodName, CategoryID, Calories, Protein, Carbs, Fat)
VALUES
('Broccoli', 3, 34, 2.8, 6.6, 0.4),
('Spinach', 3, 23, 2.9, 3.6, 0.4),
('Carrots', 3, 41, 0.9, 10, 0.2),
('Kale', 3, 49, 4.3, 9, 0.9),
('Peas', 3, 81, 5.4, 14, 0.4),
('Green Beans', 3, 31, 1.8, 7, 0.1),
('Bell Peppers (Red)', 3, 31, 1, 6, 0.3),
('Cucumber', 3, 16, 0.7, 3.6, 0.1),
('Cauliflower', 3, 25, 2, 5, 0.3),
('Sweetcorn', 3, 86, 3.2, 19, 1.2);
INSERT INTO Foods (FoodName, CategoryID, Calories, Protein, Carbs, Fat)
VALUES
('Apple', 4, 52, 0.3, 14, 0.2),
('Banana', 4, 89, 1.1, 23, 0.3),
('Orange', 4, 47, 0.9, 12, 0.1),
('Strawberry', 4, 33, 0.7, 8, 0.3),
('Blueberry', 4, 57, 0.7, 14.5, 0.3),
('Grapes', 4, 69, 0.7, 18, 0.2),
('Pineapple', 4, 50, 0.5, 13, 0.1),
('Mango', 4, 60, 0.8, 15, 0.4),
('Kiwi', 4, 61, 1.1, 15, 0.5),
('Pear', 4, 57, 0.4, 15, 0.1);
INSERT INTO Foods (FoodName, CategoryID, Calories, Protein, Carbs, Fat)
VALUES
('Whole Milk', 5, 61, 3.2, 4.8, 3.3),
('Skim Milk', 5, 34, 3.4, 5, 0.1),
('Yogurt (Full-fat)', 5, 61, 3.5, 4.7, 3.3),
('Greek Yogurt (Full-fat)', 5, 97, 10, 3.6, 5.3),
('Cottage Cheese', 5, 98, 11.1, 3.4, 4.3),
('Cheddar Cheese', 5, 403, 25, 1.3, 33),
('Mozzarella', 5, 280, 28, 3.1, 17),
('Feta Cheese', 5, 264, 14.2, 4.1, 21.3),
('Ricotta', 5, 174, 11.3, 3, 13),
('Butter', 5, 717, 0.9, 0.1, 81.1);
INSERT INTO Foods (FoodName, CategoryID, Calories, Protein, Carbs, Fat)
VALUES
('White Rice (cooked)', 6, 130, 2.4, 28, 0.3),
('Brown Rice (cooked)', 6, 111, 2.6, 23, 0.9),
('Pasta (cooked)', 6, 131, 5, 25, 1.1),
('Quinoa (cooked)', 6, 120, 4.1, 21.3, 1.9),
('Oats (dry)', 6, 389, 16.9, 66.3, 6.9),
('Bread (Whole Wheat)', 6, 247, 13, 41, 4.2),
('Potato (boiled)', 6, 87, 1.9, 20.1, 0.1),
('Sweet Potato (baked)', 6, 90, 2, 21, 0.1),
('Corn (cooked)', 6, 96, 3.4, 21, 1.5),
('Barley (cooked)', 6, 123, 2.3, 28.2, 0.4);
INSERT INTO Foods (FoodName, CategoryID, Calories, Protein, Carbs, Fat)
VALUES
('Almonds', 7, 579, 21.2, 21.7, 49.9),
('Walnuts', 7, 654, 15.2, 13.7, 65.2),
('Cashews', 7, 553, 18.2, 30.2, 43.9),
('Pistachios', 7, 562, 20.2, 27.5, 45.3),
('Peanuts', 7, 567, 25.8, 16.1, 49.2),
('Hazelnuts', 7, 628, 14.1, 16.7, 60.8),
('Brazil Nuts', 7, 659, 14.3, 12.3, 66.4),
('Macadamia', 7, 718, 7.9, 14, 75.8),
('Pine Nuts', 7, 673, 13.7, 13.1, 68.4),
('Chia Seeds', 7, 486, 16.5, 42.1, 30.7);
INSERT INTO Foods (FoodName, CategoryID, Calories, Protein, Carbs, Fat)
VALUES
('Lentils (cooked)', 9, 116, 9, 20, 0.4),
('Chickpeas (cooked)', 9, 164, 8.9, 27.4, 2.6),
('Black Beans (cooked)', 9, 132, 8.9, 23.7, 0.5),
('Kidney Beans (cooked)', 9, 127, 8.7, 22.8, 0.5),
('Navy Beans (cooked)', 9, 140, 8.2, 26, 0.6),
('Pinto Beans (cooked)', 9, 143, 9, 27, 0.8),
('Edamame', 9, 121, 11.9, 8.9, 5.2),
('Tempeh', 9, 193, 20.3, 7.6, 10.8),
('Tofu (firm)', 9, 76, 8, 1.9, 4.8),
('Split Peas (cooked)', 9, 116, 8.3, 21.1, 0.4);
SHOW TABLES;
SELECT * FROM Categories;
SELECT * FROM Foods;

