**AssiTrack — CSCI 4311 Group Project**

Section 2 \- Group App \- Topic 13 — Assignment Tracker

AssiTrack is a mobile application designed to help IIUM students organise their assignments, manage deadlines and monitor their academic progress in one place. The application aims to improve time management, reduce missed deadlines and encourage better academic productivity. 

**Members**  
1\. Siti Aishah binti Abdul Aziz (2316920) – built: About and Profile screens, Assignment model, JSON serialization, data persistence, statistic card and remaining workload card  
 2\. Nur Afiqah Natasya binti Mohammad Azma (2311586) — built: Assignment Details screen, Add/Edit Assignment screen, form validation and delete confirmation.  
3\. Nor Nadhira binti Nor Hisham (2311522) — built: Assignment List screen, search, filtering, sorting and overdue highlighting.

**How to run it:**   
Clone repository: 

| git clone https\://github.com/shahaziz04/assitrack.git cd assitrack |
| :---- |

Install dependencies and run the application:

| flutter pub get |
flutter run |
| :---- |

**Demo videos:**

| Member | Demonstates |
| :---- | :---- |
| Siti Aishah binti Abdul Aziz | About and Profile screens, profile management, Assignment model, statistics card, remaining workload, data persistence and application restart |
| Nur Afiqah Natasya binti Mohammad Azma | Assignment Details, Add/Edit form, form validation and delete confirmation |
| Nor Nadhira binti Nor Hisham | Assignment List, search, filtering, sorting and overdue highlighting |

Youtube Link:  
[https\://youtu.be/Qozo9jgRQA4](https://youtu.be/Qozo9jgRQA4)

**Features Checklist**  
Core spec

1. Four screens \- Assignment List, Assignment Details, Add/Edit Assignment and About/Profile  
2. One model class with nine fields — id, title, course, dueDate, description, isCompleted, hours, createdAt and priority  
3. Full CRUD — add, read, edit and delete with confirm dialogue   
4. Data survives a restart (shared\_preferences)   
5. Search / filter on the assignment list   
6. Form validation — at least two validation rules   
7. One custom widget reused in two places 

**Topic-specific features**

* Overdue detection — identify unfinished assignments that have passed their due date   
* Overdue highlighting — visually distinguish overdue assignments from other assignments  
* Estimated completion hours — store estimated hours required for each assignment   
* Assignment filtering — All, This Week, Done and Overdue 

**Extensions**

* E2 — Sort Menu: organise assignments using sorting options  
* E3 — Statistics Card: display total, completed, pending and overdue assignments, including completion percentage and progress ba

**Additional features**

* Personalised Profile — edit, save and reset student name, matric number and bio  
* Profile Data Persistence — store student profile information using SharedPreferences  
* Remaining Workload — calculate the total estimated hours required to complete unfinished assignments  
* About AssiTrack — display application information, version, main features and course information  
* Development Team — display group members' names and matric numbers  
* Share AssiTrack — share application information using SharePlus  
* Profile Avatar — display a consistent profile picture using a reusable widget 


**Contribution table**

| Member | Built |
| :---- | :---- |
| Siti Aishah binti Abdul Aziz | About screen (about\_screen.dart), Profile screen (profile\_screen.dart), Assignment model (assignment.dart), JSON serialization, assignment and profile data persistence (assignment\_storage.dart, profile\_storage.dart), statistics card (E3) (stats\_card.dart), remaining workload card (workload\_card.dart) and reusable profile avatar (profile\_avatar.dart). |
| Nur Afiqah Natasya binti Mohammad Azma | Assignment Details screen (assignment\_detail\_screen.dart), Add/Edit Assignment screen (assignment\_form\_screen.dart), form validation and delete confirmation. |
| Nor Nadhira binti Nor Hisham | Assignment List screen (assignment\_list\_screen.dart), search and filtering functionality, sorting (E2) and overdue highlighting. |

**Tachnologies Used**

* Flutter  
* Dart  
* Material UI  
* SharedPreferences  
* JSON serialization   
* SharePlus  
* Git and Github


**System testing**  
The application is tested to verify its functionality, navigating, data presistence, form validation and user interface

**Functional testing**

* Assignment creation, viewing, editing and deletion  
* Delete confirmation  
* Form validation  
* Search, filtering and sorting  
* Overdue assignment highlighting  
* Profile editing, saving and resetting  
* About screen navigation  
* Development Team Diaoluge  
* Share AssiTrack functionality  
* Academic progress statistic calculation  
* Remaining workload calculation  
* Assignment data persistence after application restart 


**Code analysis**  
To check the application for code errors and warnings: 

| flutter analyze |
| :---- |

