# Our Technical Documentation File For The Final Team Report

Our product, "SMARTBITE", is a tool that can be used for the tracking of user's dietary habits, the creation of personalized meal plans and data visualization for both unique user data and the latest food trends, through various graphs. More specifically, it is a web application, which was built using the "Flask" Framework. Users can provide their personal data, such as their weight, height, goal weight, birthday and sex, into our web app's designated text fields. Once the gathering of information ends, our product's algorithm calculates the BMI of the user and displays a short summary, consisiting of the user's obesity class and estimated calorie needs. Moving forward, once the user has signed-up or logged in, they can choose their meals for each time of day/night and get their very own personalized meal plan. Additionally, they can see various graphs displaying the latest food trends, while also get the opportunity to track their progres,s using their own dynamically generated graph. Finally, our product's database, is responsible for storing securely and hashing user's data, storing all of our product's meal options and their respective calories and providing the unique user values for the dynamically-generated graph. These responsibilities of our database, ensure that it is our backbone in providing the required functionality that is expected of our product.
To create the database, we used the "SQLite" Library and it is automatically created, once the our app is run.

Our application, as a whole, satisfies the requirement of not depending/relying on any IDE, for it to run. It can be run successfully from the command line, using the Python Programming Language and of course, the "Flask" Framework/Library, which we used to build are app on. The only prerequisites, for anyone that wants to run our application for their own use and form the source itself, are to have a version of Python installed(at least 3.10+) and an installation of "pip" as well. The following actions, need to be taken, in order to run our product/web application from the source.

Firstly, our team's product files, reside in our GitLab repository. In order for someone to run our paplication, they will need to clone our team's repository, into their own stystem. They can do this with the following commands, in a CMD Window, "git clone 25-26_CE201-col_team18" and "cd 25-26_CE201-col_team18/finalProduct" .

Secondly, all libraries/dependencies that our team used for different code parts/functions/methods, also need to be installed by the user who wants to run our program on their own system. We have made use of the libraries, "Flask", "Werkzeug", "python-dotenv", "pandas", "matplotlib", "seaborn", "numpy". The "sqlite3" library, that our team used for our databse, does not need to be installed separately, as it is already a part of Python itself. The same goes for the "os" Library, which we used to save our graphs in our web application, as it comes pre-installed with every Python Environment. In order to install all these dependencies, open the terminal of any IDE and use the command "pip install flask werkzeug python-dotenv pandas matplotlib seaborn numpy" . In a nutshell, these dependencies were used to generate our graphs, connect our database to our python files, run our app on the designated web server and encrypt user's data. We went into deeper detail of how we made use of these libraries, in our Markdown Document "Product Implementation Report".

Once the dependencies, have been successfully downloaded/installed, the user can now run our application. They can do so by typing the command in the terminal of any IDE "python app.py" , in order to kickstart "Flask" and run our app. They can then open the app in the browser, "http://127.0.0.1:5000/" . Our app's "main method"/"main entry point", resides inside "finalProduct/app.py". Once the user runs that file, the development server "Flask" starts running and our database is automatically initialised, as the file contains functions that create its tables automatically, ensuring that the executable file can successfully create the database itself and connect it to the rest of our files.

As a quick note, we made sure that our database is correctly created during the startup procedure of our app, through this blokc of code here, "with app.app_context(): init_db()" .

Regarding CSV Files, our web application DOES NOT make use of any CSV Files and they are therefore not a requirement in our app's successfull execution. All database files are created automatically, as we stated before and the entirety of our graph vlaues and user data, are stored in our app's database.

Since our app was built using the Python Programming Language, we created an executable package of it, using "PyInstaller". Its Name is "app.exe". Once the user has downloaded the executable file, they can run our application, without conducting any source compilation or executing nay of the downloadsand commands we mentioned earlier. They can simply open the Executable File Itself. All of the dependencies/libraires, are a part of the executable file itself, so no installations are required. In regards to our database, the user IS NOT required to manually set it up/create it. All of the database-relevant files, are bundled in the executable file and we have dedicated functions in our files, which automatically create any required tables of our database. Here is the link to our executable file of our application/final product:

[The Executable File Of Our Product!](https://cseegit.essex.ac.uk/25-26-ce201-col/25-26_CE201-col_team18/-/blob/b28354368922118e429f69e9d432d383efe7e7f8/finalProduct/dist/app.exe)

After rigorous testing, covering all areas of our app's code files, including the web interfaces/web pages, front-end and back-end related files, .etc. , we are pleased to inform that there are no known bugs in any part of our final product. Any issues that arose, during the various testing methodologies we used to test our product and after the creation of our executable file, were promptly fixed. One thing to note, however, is the time that takes for our graphs to be displayed to the user, after they click the button thta directs them to the relevant webpage. The "matplotlib" Library, takes a while to process the request and the unique data of the user for the creation of the dynamic graph, which makes the loading of the graph webpage and subsequent creation of the dynamic graph, a bit slow.

Finally, for future expansion and organization/mapping purposes of our product/web app/application, we will state our overall project structure. 

The files that reside in the top level of our project's directory are "app.py", "database.py", "dynamicGraphs.py", "nutrition_graphs.py", "diet_foods.sql". 

In the "templates" directory, we have our HTML Files, which are "step1.html", "step2.html", "step3.html", "step4.html", "step5.html", "step6.html", "signup.html", "login.html", "privacyPolicy.html", "result.html", "mealChoices.html", "mealPlan.html", "index.html", "landing.html", "analytics.html", "dbtest.html", " DBTestMenu.html".

In our "static" directory and in subsequently in our "images" directory, we have all of the ".png" Images, that are generated from our product. Both the static ones and the dynamic one.

In our "PyTesterTests" Directory, we have our Tester Python Files. These are, "__init__.py", "conftest.py", "test_database.py", "test_routes.py".

Any CSS Styling, is embedded in our HTML Files and not in external CSS Files.

With the coverage of all these topics, our technical documentation of our product/web application/app "SMARTBITE", is fully complete. This concludes our "README.md" Technical Documentation File.






