# Banking Management System

A web-based Banking Management System developed using **Java, JSP, JDBC, MySQL, HTML, CSS, and JavaScript**. The application provides an admin interface to manage customers, bank accounts, deposits, withdrawals, and transaction records.

## 🚀 Features

### Admin Authentication
- Admin login and logout functionality.
- Session-based authentication.
- Protected dashboard and management pages.

### Customer Management
- Add new customers.
- View customer records.
- Search customers.
- Update customer details.
- Delete customer records.

### Account Management
- Create bank accounts for customers.
- View account details.
- Manage account information.
- Close eligible accounts.

### Banking Transactions
- Deposit money into accounts.
- Withdraw money with sufficient balance validation.
- Maintain transaction records.
- View transaction history.
- Update account balances during transactions.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java | Application logic |
| JSP | Dynamic web pages |
| JDBC | Database connectivity |
| MySQL | Database management |
| HTML5 | Page structure |
| CSS3 | Styling |
| JavaScript | Client-side validation |
| Maven | Dependency and project management |
| Apache Tomcat 10.1 | Web application server |

## 📂 Project Structure

```text
banking-management-system/
│
├── database/
│   └── banking_db.sql
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/banking/util/
│       │       └── PasswordUtil.java
│       │
│       └── webapp/
│           ├── assets/
│           │   ├── css/
│           │   └── js/
│           │
│           ├── includes/
│           │   ├── db.jsp
│           │   ├── auth.jsp
│           │   └── header.jsp
│           │
│           ├── WEB-INF/
│           │   └── web.xml
│           │
│           └── JSP pages
│
├── .gitignore
├── INTERVIEW_NOTES.md
├── README.md
└── pom.xml
```

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/sohelkhan006/banking-management-system.git
```

Navigate to the project directory:

```bash
cd banking-management-system
```

### 2. Configure MySQL Database

1. Open MySQL Workbench.
2. Open the SQL file located at `database/banking_db.sql`.
3. Execute the complete SQL script.
4. This creates the required database and tables.

### 3. Configure Database Connection

Open:

```text
src/main/webapp/includes/db.jsp
```

Update the database credentials according to your MySQL configuration:

```java
DB_USER = "root";
DB_PASSWORD = "YOUR_MYSQL_PASSWORD";
```

### 4. Build the Project

Run the following Maven command:

```bash
mvn clean package
```

After a successful build, the WAR file will be generated inside:

```text
target/banking-management-system.war
```

### 5. Deploy on Apache Tomcat

1. Copy the generated WAR file into the Tomcat `webapps` folder.
2. Start the Tomcat server.
3. Open the application in your browser.

Application URL:

```text
http://localhost:8080/banking-management-system/
```

## 🔐 Demo Login Credentials

| Field | Value |
|---|---|
| Username | admin |
| Password | admin123 |

## 💡 Concepts Implemented

- Java Database Connectivity (JDBC).
- CRUD operations using MySQL.
- SQL PreparedStatements.
- Session-based authentication.
- Form validation.
- Database transaction management.
- Commit and rollback operations.
- Password hashing.
- Maven-based project configuration.

## 🔮 Future Enhancements

- Customer login and registration.
- Improved role-based access control.
- Account statements and downloadable reports.
- Enhanced password security.
- Improved responsive user interface.

## 👨‍💻 Author

**Sohel Khan**

Computer Engineering Student | Java Full Stack Developer

- GitHub: [sohelkhan006](https://github.com/sohelkhan006)
- Portfolio: [My Portfolio](https://soheldevportfolio.netlify.app)

---

⭐ If you find this project useful, consider giving the repository a star!