# database-project1
Kurshat Muhammet and Zhuyutong Li (Sarah)
Repository for Project 1 of Database Design (CS3200).

URL to ERD: https://lucid.app/lucidchart/5144d978-c9f0-481a-9a63-d3f8a4dadc9e/edit?invitationId=inv_7394e04d-57ff-477f-8e17-d7a6a7e53907

Relational Schema in BCNF is in requirements document.

AI Disclosure -

Sarah:
For this assignment, I used Claude Sonnet 4.6 (Anthropic) to assist in generating the expected query outputs documented in the SQL files. I provided Claude with my complete FieldFlow test dataset and asked it to predict the output for each of the seven queries based on that data. I independently wrote and executed all queries in DB Browser for SQLite, and verified the expected outputs against the actual results returned by the database.

Kurshat:
I used llama3 (Meta) locally run on my computer to help me generate the test data, since the data generation sites were too broad for the data I needed (specifically, the skills and the dispatchers as well as the comments for `Review`). I wrote the SQL myself. Here's the prompt I used:

"
give a bunch of test data for a field technician application’s database, include:  -Person attribute: (personID, name, email, phone) -Region attribute: (regionId, regionName, city, state) -Skill: (skillId, skillName, category) -Client: (personId, address, regionId) -Dispatcher: (personId, department) -Technician: (personId, isAvailable, regionId) -Technician_skill: (technicianId, skillId) -Job: (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) -Review: (reviewId, rating, comment, reviewDate, jobId)  20 Persons 5 Regions 6 Skills 8 Clients 4 Dispatchers 8 Technicians 18 Technician skills (each technician should have 1-3 skills) 15 Jobs 10 Reviews  comments should be concise for Review
"