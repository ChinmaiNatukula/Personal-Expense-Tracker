# 💰 Personal Expense Tracker

A web-based **Personal Expense Tracker** developed using Java, JDBC, Servlets, JSP, HTML, CSS, JavaScript, and MySQL. This application helps users manage their daily expenses, maintain financial records, and monitor their spending activities.

The application provides two separate modules: **User Dashboard** and **Admin Dashboard**. Users can register, log in, add, view, update, and delete their personal expenses. Admins can manage registered users, view expenses across the application, and monitor overall expense activities.

## 🚀 Project Overview

The main objective of this project is to develop a simple and user-friendly web application for managing daily financial activities.

The application follows MVC architecture and uses JDBC to connect the Java application with the MySQL database. Servlets handle user requests and business operations, while JSP pages display dynamic content.

### Key Objectives
- Simplify daily expense tracking.
- Maintain expense records in a database.
- Provide separate access for Admin and Users.
- Perform CRUD operations on expense records.
- Monitor and manage expenses efficiently.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend programming |
| JDBC | Database connectivity |
| Servlets | Handle HTTP requests and responses |
| JSP | Dynamic web page development |
| HTML5 | Frontend page structure |
| CSS3 | Styling and page design |
| JavaScript | Client-side functionality |
| MySQL | Database management |
| Apache Tomcat 10 | Application server |
| Eclipse IDE | Development environment |
| MySQL Workbench | Database management |

## ✨ Features

### 👤 User Module
- User Registration
- User Login and Logout
- User Dashboard
- Add New Expenses
- View Expense Details
- Update Expense Records
- Delete Expense Records
- View Personal Expense History
- Manage Personal Expenses

### 🛡️ Admin Module
- Separate Admin Login
- Admin Dashboard
- View Registered Users
- Add and Manage Users
- View All User Expenses
- Manage Expense Records
- Monitor Overall Expense Activities

### 📊 Expense Management
- Add expense amount and category.
- Store expense date and description.
- View expense details.
- Update existing expense information.
- Delete unwanted expense records.
- Maintain expense information in MySQL.

## 📂 Project File Structure

```text
Personal-Expense-Tracker/
│
├── src/
│   └── main/
│       │
│       ├── java/
│       │   └── com/
│       │       └── expensetracker/
│       │           │
│       │           ├── DAO/
│       │           │   ├── UserDAO.java
│       │           │   ├── ExpenseDAO.java
│       │           │   └── AdminDAO.java
│       │           │
│       │           ├── model/
│       │           │   ├── User.java
│       │           │   └── Expense.java
│       │           │
│       │           ├── servlet/
│       │           │   ├── LoginServlet.java
│       │           │   ├── RegisterServlet.java
│       │           │   ├── ExpenseServlet.java
│       │           │   ├── AdminLoginServlet.java
│       │           │   └── AdminServlet.java
│       │           │
│       │           └── util/
│       │               └── DBConnection.java
│       │
│       └── webapp/
│           │
│           ├── css/
│           │   └── style.css
│           │
│           ├── js/
│           │   └── script.js
│           │
│           ├── images/
│           │
│           ├── login.jsp
│           ├── register.jsp
│           ├── admin-login.jsp
│           ├── user-dashboard.jsp
│           ├── admin-dashboard.jsp
│           ├── add-expense.jsp
│           ├── view-expenses.jsp
│           └── index.jsp
│
├── database/
│   └── database.sql
│
├── README.md
├── .gitignore
└── pom.xml
```

*Note: This is a logical example of the project structure. Actual filenames and folders may differ depending on your Eclipse project configuration.*

## 🏗️ Project Architecture

This project follows the **MVC (Model-View-Controller)** architecture.

1. **Model:** Contains Java classes representing users and expenses.
2. **View:** JSP pages display the application interface.
3. **Controller:** Servlets handle HTTP requests and responses.
4. **DAO (Data Access Object):** Executes database operations using JDBC.
5. **Database:** MySQL stores user and expense information.

### Application Workflow

```text
          User / Admin
                |
                v
          Login / Register
                |
                v
             Servlet
                |
                v
             DAO Layer
                |
                v
           MySQL Database
                |
                v
          Response to JSP
                |
                v
        User / Admin Dashboard
```

## 🗄️ Database Configuration

**Database:** MySQL

Create the database using MySQL Workbench:

```sql
CREATE DATABASE expense_tracker;
USE expense_tracker;
```

Create the required user and expense tables according to the SQL queries used in your DAO classes.

### JDBC Connection Example

```java
String url = "jdbc:mysql://localhost:3306/expense_tracker";
String username = "root";
String password = "YOUR_PASSWORD";

Connection con = DriverManager.getConnection(
    url, username, password
);
```

Configure your actual database credentials in `DBConnection.java`. Never upload your real database password to GitHub.

## ⚙️ Installation and Setup

### Prerequisites

- JDK 17
- Eclipse IDE
- Apache Tomcat 10
- MySQL Server
- MySQL Workbench
- MySQL JDBC Driver

### Steps to Run the Project

**Step 1:** Clone the repository.

```bash
git clone https://github.com/ChinmaiNatukula/Personal-Expense-Tracker.git
```

**Step 2:** Open Eclipse IDE.

**Step 3:** Import the project using:

File → Import → Existing Projects into Workspace.

**Step 4:** Configure Apache Tomcat Server.

**Step 5:** Create the MySQL database and required tables.

**Step 6:** Configure the database connection in `DBConnection.java`.

**Step 7:** Add the MySQL JDBC Driver.

**Step 8:** Run the project on Apache Tomcat Server.

**Step 9:** Open your browser:

```text
http://localhost:8080/Expense_Tracker/
```

## 📚 Learning Outcomes

Through this project, I gained practical knowledge of:

- Java programming and Object-Oriented Programming.
- Java Servlets and JSP.
- JDBC database connectivity.
- MVC architecture.
- DAO design pattern.
- MySQL database operations.
- CRUD operations.
- HTTP sessions and user authentication.
- Admin and User dashboard development.
- Web application deployment using Apache Tomcat.

## 🔮 Future Enhancements

- Monthly and yearly expense reports.
- Expense analytics using charts.
- Budget management.
- Download expense reports as PDF.
- Advanced expense filtering and searching.
- Monthly spending notifications.

## 👩‍💻 Developer

**Natukula Chinmai**

GitHub: [ChinmaiNatukula](https://github.com/ChinmaiNatukula)

Project: [Personal Expense Tracker](https://github.com/ChinmaiNatukula/Personal-Expense-Tracker)

---

⭐ If you find this project useful, consider giving this repository a star!

