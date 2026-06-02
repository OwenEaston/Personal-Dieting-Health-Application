#Imported Libraries that I will use to create Graphs.
import numpy as np
import pandas as pd
from matplotlib import pyplot as plt
import seaborn as sns

#Reads my Excel File I got from Moodle and then Prints the Data in it.
df = pd.read_excel('Food_and_Nutrition_ExampleDataset.xlsx', engine='openpyxl')
print(df)

'''
When created, 2 of the Bar Plots have the X-Axis all bunched up Together.
So I need to fix that. [BUG #1] [FIXED]
This is because we have Columns that only have 1 Unique Value.
So I decided to exclude them from this Specific Plot by creating an Array
of Sorts of all the Other Columns that didn't have this Issue.
I also had to adjust the Size of the X and Y Axis from 10 to 15 to accommodate the Values of
the other Columns better since there is more Space now.
'''
#Creates a Basic Bar Plot for each Column of my Data File.
df_subset=df[['Calories','Protein(g)','Carbs(g)','Fat(g)','Sugar(g)','Fiber(g)']]
df_subset.hist(figsize=(10,10), xlabelsize=15, ylabelsize=15)
plt.show()

'''
Creates a Correlation Heatmap for my Data.
Since, this cannot be done if I have Columns of Non-Numeric Value, like Porridge(...),
we need to select the Numeric Columns First and then create our Heatmap. [BUG #2] [FIXED]
The Heatmap can help Us find Hidden Correlation or Relationships between our
Selected Data. For Example, the Red Line in the Middle and the Orange Squares show where we have
Positive Correlation (so 1) and the Blue/Cyan ones show were Correlation is Negative.
Grey or Beige Colors show a Balanced Correlation/Relationship between our Variables. 
'''
numbers_df = df.select_dtypes(include=[np.number])

numbers_df.corr()
f, ax = plt.subplots(figsize=(10,10))
sns.heatmap(numbers_df.corr(), annot=True, cmap="coolwarm", linewidths=.5)
plt.show()

'''
Creates a Bar Plot for my Data.
Once again, I have a Bug regarding the X-Axis that I need to fix.
All of the Data there are Bunched Up Together.
This can be fixed by rotating the Values Vertically, instead of
Horizontally which is the Default. 
For that I used "plt.xticks(rotation=90)". [BUG #3] [FIXED]
'''
sns.barplot(data=df, x='Food_Name', y='Calories')
plt.xticks(rotation=90)
plt.show()

'''
Creates a Distribution Plot for my Calorie Data.
I originally used "distplot" but I got a Warning from the IDE that it is Deprecated,
and got advised to use "displot" instead. Not exactly a Bug though.
'''
sns.displot(df['Calories'])
plt.show()

'''
Creates a Pie Chart Plot for our Selected Data.
The First 3 Lines are responsible for counting the Stuff
each Meal Type has. It then saves them into a Variable "x"
and the Time of Day that we eat Food in, such as Breakfast,
Lunch, Dinner is saved into a Variable "labels". These
create both of our Axis. This basically showcases, how many
Foods each Time of Day Meal has.
'''

meal_counts = df['Meal_Type'].value_counts()
x=meal_counts.values
labels=meal_counts.index

colors = plt.get_cmap('Blues')(np.linspace(0.2, 0.7, len(x)))
fig, ax = plt.subplots()
ax.pie(x, labels=labels, colors=colors, radius=3, center=(4, 4),
       wedgeprops={"linewidth": 1, "edgecolor": "white"}, frame=True)
ax.set(xlim=(0, 8), xticks=np.arange(1, 8),
       ylim=(0, 8), yticks=np.arange(1, 8))
plt.show()


'''
Creates a Scatter Plot for our Selected Data.
The First 3 Line specify which Columns will be used for
the Plot Creation. Scatterplots help Us see if there's any Correlation/
Relationship with our Selected Data, just like the Heatmap. If the Dots trend Upwards,
that shows Positive Correlation, meaning that if 1 Variable increases,
the other one does too. If they Trend Downwards, it shows Negative Correlation,
meaning that if 1 Variable increases, the other one decreases. If our Data
is randomly Scattered or has a lot of Outliers, that can show Unusual Data or
Limited Relationship between our Selected Data.
'''
x=df['Calories']
y=df['Protein(g)']
sizes=df['Fiber(g)']

sizes = np.random.uniform(15, 80, len(x))
colors = np.random.uniform(15, 80, len(x))

fig, ax = plt.subplots()
ax.scatter(x, y, s=sizes, c=colors, vmin=0, vmax=100)
plt.show()