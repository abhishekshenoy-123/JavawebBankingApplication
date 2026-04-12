# JavaBankingApplication

A full-stack banking web application built with **Java Servlets**, **JSP**, and **MySQL** — supporting role-based access control, CRUD operations, and secure session management.

---

## Tech Stack

| Layer      | Technology              |
|------------|-------------------------|
| Frontend   | JSP, HTML, CSS          |
| Backend    | Java Servlets (JDK 8+)  |
| Database   | MySQL                   |
| Server     | Apache Tomcat 9+        |

---

## Features

### Authentication
- Secure login/logout via Servlets and HTTP Sessions
- Role-based access: **Admin**, **Manager**, **Customer**

### Dashboards
- Dedicated dashboards per role
- Forms for adding customers, creating branches, and performing transactions
- Frontend and backend input validation

### CRUD Operations
Manage **Customers**, **Branches**, and **Managers** with full create, read, update, and delete support backed by MySQL.

---

## Project Structure

```
JavaBankingApplication/
├── src/
│   ├── Authentication/
│   │   ├── LoginServlet.java
│   │   └── LogoutServlet.java
│   └── NewUser/
│       ├── AddCustomerServlet.java
│       ├── AddManagerServlet.java
│       ├── AdminServlet.java
│       ├── CustomerOperationServlet.java
│       ├── ReportServlet.java
│       └── UpdateCustomerServlet.java
├── WebContent/
│   ├── index.jsp
│   ├── login.jsp
│   ├── AdminDashboard.jsp
│   ├── ManagerDashboard.jsp
│   ├── CustomerDashboard.jsp
│   ├── AddCustomer.jsp
│   ├── CreateBranch.jsp
│   ├── UpdateCustomer.jsp
│   ├── CustomerOperation.jsp
│   └── WEB-INF/
│       └── web.xml
```

---

## Prerequisites

- Java JDK 8 or higher
- Apache Tomcat 9 or above
- MySQL Server
- Eclipse IDE or Spring Tool Suite (STS)

---

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/JavaBankingApplication.git
cd JavaBankingApplication
```

### 2. Set Up the Database

```sql
CREATE DATABASE banking_db;
```

Import the provided SQL schema (if available), then update the DB credentials in your servlet connection class:

```java
String url  = "jdbc:mysql://localhost:3306/banking_db";
String user = "root";
String pass = "your_password";
```

### 3. Configure the Server

1. Open the project in Eclipse / STS as a **Dynamic Web Project**
2. Add and configure an Apache Tomcat server in the IDE
3. Deploy the project to Tomcat

### 4. Run the Application

Start Tomcat and navigate to:

```
http://localhost:8080/JavaBankingApplication
```

---

## Architecture Overview

This project follows an MVC-like pattern:

- **Model** — MySQL database accessed via JDBC
- **View** — JSP pages render dynamic HTML
- **Controller** — Java Servlets handle HTTP requests, business logic, and session state

---

## License

This project is open source. Feel free to use, modify, and distribute with attribution.
