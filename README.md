# Banking Management System (Fresher Level)

A simple academic banking simulation using JSP, JDBC, MySQL, Maven and Apache Tomcat. It follows the supplied project synopsis: JSP pages handle requests and JDBC connects to MySQL. It does not use Servlets, Spring, Hibernate or Spring Boot.

## Features
- Admin login and logout with session check
- Dashboard summary
- Add, list, search, edit and delete customers
- Create and list accounts
- Deposit and withdrawal
- Transaction history
- PreparedStatement for SQL parameters
- Database transaction with commit/rollback for deposits and withdrawals

## Technology
- Java 24
- JSP 3.1 (Jakarta)
- JDBC
- MySQL 8
- Maven WAR
- Apache Tomcat 10.1

## Setup
1. Open `database/banking_db.sql` in MySQL Workbench and execute it.
2. Open `src/main/webapp/includes/db.jsp`.
3. Set `DB_USER` and `DB_PASSWORD` to your local MySQL credentials.
4. In IntelliJ, open this folder as a Maven project.
5. Run `mvn clean package`.
6. Copy `target/banking-management-system.war` into Tomcat 10.1 `webapps`.
7. Start Tomcat and open `http://localhost:8080/banking-management-system/`.

## Demo login
- Username: `admin`
- Password: `admin123`

The SQL script stores a SHA-256 password hash for this demo account. This is for demonstrating hashing only; production systems should use a password-hashing algorithm designed for passwords, such as Argon2id, bcrypt or PBKDF2.

## Important files to explain in an interview
- `includes/db.jsp`: central JDBC connection helper
- `includes/auth.jsp`: session check for protected pages
- `login.jsp`: admin login and session creation
- `customer-add.jsp`: INSERT and UPDATE customer operations
- `customer-list.jsp`: SELECT and search
- `customer-delete.jsp`: safe customer deletion restriction
- `account-add.jsp`: creates an account for an existing customer
- `deposit.jsp` and `withdraw.jsp`: update balance and transaction history atomically
- `transactions.jsp`: displays transaction records
- `database/banking_db.sql`: tables, keys and relationships

## GitHub upload
Create a public repository named `banking-management-system`, then run these commands from the project root:

```bash
git init
git add .
git commit -m "Build JSP JDBC Banking Management System"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/banking-management-system.git
git push -u origin main
```

Replace `YOUR-USERNAME`. Do not commit real database passwords. Before publishing, replace the placeholder in `db.jsp` with a local-only configuration strategy or document how each user sets their own credentials.

## Interview explanation
This project follows a simple flow: the admin submits a JSP form, JSP reads the request parameters, JDBC PreparedStatement runs SQL against MySQL, and the JSP displays the result. A session keeps the admin logged in. During a deposit or withdrawal, the application starts a database transaction, locks the account row, updates its balance, inserts the transaction record, and commits both changes. If an operation fails, it rolls back.

## Scope and safety
This is a classroom demo only. Use dummy data. It does not connect to payment networks or handle real money. The sample implementation uses JSP scriptlets to match the requested learning scope; larger applications should separate presentation and business logic more strictly.
