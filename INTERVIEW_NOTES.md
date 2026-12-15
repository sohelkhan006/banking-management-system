# Banking Management System – Interview Notes

## 1. What is the project?
A web-based demo to manage customers, bank accounts and sample transactions using JSP, JDBC and MySQL.

## 2. Why JSP?
JSP lets us create dynamic web pages using Java on the server. In this project, form submission and result display are handled by JSP pages.

## 3. What is JDBC?
JDBC is the Java API used to connect Java code to a relational database and execute SQL statements.

## 4. Why PreparedStatement?
It passes user input as parameters instead of joining input into SQL strings. This helps prevent SQL injection and handles values safely.

## 5. What is a session?
A session stores information across multiple requests. Here, the admin ID is stored after successful login and checked on protected pages.

## 6. Explain deposit and withdrawal.
The app starts a database transaction, locks the account row, checks the balance for withdrawals, updates the balance and inserts a transaction history row. It commits if both operations succeed; otherwise it rolls back.

## 7. Explain the database relationship.
One customer can have multiple accounts. One account can have multiple transactions. Foreign keys connect the related tables.

## 8. Why not delete an account with transaction history?
Financial history should remain consistent. This simple version does not provide account deletion; the schema includes account status for future closure functionality.

## 9. What would you improve?
Use a stronger password-hashing algorithm, move database credentials outside web content, add CSRF protection, use a separate service layer, and improve output escaping and validation.
