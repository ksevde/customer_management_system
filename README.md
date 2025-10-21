# CustomerManagementSystem
CustomerManagementSystem is a desktop application built with Java Swing for managing customers, products, and orders. 
It uses MySQL as the database and supports basic CRUD (Create, Read, Update, Delete) operations for both customers and products.

## Features
- Add, view, update, and delete customers
- Add and delete products
- Create orders for customers
- User-friendly interface built with Java Swing

## Technologies
- Java (Swing)
- MySQL
- JDBC (Java Database Connectivity)

## Getting Started
Follow these steps to set up and run the project on your machine:

1. **Clone the repository**
```bash
git clone https://github.com/ksevde/customer_management_system.git
```
2. **Set up the MySQL database**
  - Make sure MySQL is installed and running.
  - If a database.sql file is provided, import it into your MySQL server to create the necessary tables.

3. **Configure database connection**
  - Open Database.java and update the following fields with your MySQL credentials:
```java
private final String DB_URL = "jdbc:mysql://localhost:3306/your_database"; // Replace with your database name
private final String DB_USERNAME = "your_username"; // Replace with your MySQL username
private final String DB_PASSWORD = "your_password"; // Replace with your MySQL password
```
  - The project connects to a MySQL database using the credentials defined in `Database.java`.
  - By default, in your local setup, the database name is `customermanagement`, username is `root`, and password is `123`.

4. **Run the application**
  - Open the project in IntelliJ IDEA or Eclipse.
  - Build and run the project.
  - Ensure the MySQL server is running before starting the application.
