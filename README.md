# Insurance Claim Management System

A web-based Insurance Claim Management System developed using Java, Spring MVC, Spring JDBC, JSP, and MySQL.

This application helps insurance staff manage insurance claim records through a simple interface. Users can register new claims, view existing claims, search records, update claim information, manage claim statuses, and delete incorrect records.

## Features

### 1. Claim Registration
- Register new insurance claims.
- Enter policy number and customer details.
- Select claim type.
- Enter claim amount, incident date, and description.
- Validate required fields.

### 2. View Claims
- Display all registered claims.
- View claim ID, customer name, policy number, claim amount, incident date, and status.

### 3. Search Claims
- Search claims using claim ID.
- Search using policy number.
- Search using customer name.

### 4. Update Claims
- Edit existing claim information.
- Update claim details and status.

### 5. Claim Status Management

Supported claim statuses:
- Pending
- Under Review
- Approved
- Rejected

### 6. Delete Claims
- Delete incorrect claim records.
- Display a confirmation prompt before deletion.

## Technologies Used

| Technology | Purpose |
|---|---|
| Java | Programming language |
| Spring MVC 6 | Web application framework |
| Spring JDBC | Database operations |
| JdbcTemplate | Simplified JDBC operations |
| JSP | Dynamic web pages |
| JSTL | JSP tag libraries |
| HTML5 | Page structure |
| CSS3 | Styling |
| MySQL | Database |
| Maven | Build and dependency management |
| Apache Tomcat 10.1 | Application server |

## Project Architecture

The application follows the Model-View-Controller (MVC) architecture.

```text
Browser
   |
   v
DispatcherServlet
   |
   v
ClaimController
   |
   v
ClaimDao
   |
   v
ClaimDaoImpl
   |
   v
JdbcTemplate
   |
   v
MySQL Database
```

## Project Structure

```text
InsuranceClaimManagement/
│
├── database/
│   └── insurance_claim_db.sql
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/insurance/
│       │       ├── controller/
│       │       │   └── ClaimController.java
│       │       ├── dao/
│       │       │   ├── ClaimDao.java
│       │       │   └── ClaimDaoImpl.java
│       │       └── model/
│       │           └── InsuranceClaim.java
│       │
│       └── webapp/
│           ├── assets/
│           │   └── css/
│           │       └── style.css
│           ├── WEB-INF/
│           │   ├── views/
│           │   │   ├── claim-list.jsp
│           │   │   ├── claim-form.jsp
│           │   │   ├── claim-details.jsp
│           │   │   └── error.jsp
│           │   ├── web.xml
│           │   └── dispatcher-servlet.xml
│           └── index.jsp
│
├── .gitignore
├── INTERVIEW_NOTES.md
├── README.md
└── pom.xml
```

## Database Setup

Database name: `insurance_claim_db`

Main table: `insurance_claim`

The table stores:
- Claim ID
- Policy Number
- Customer Name
- Claim Type
- Claim Amount
- Incident Date
- Description
- Claim Status

### Create the Database

1. Open MySQL Workbench.
2. Open `database/insurance_claim_db.sql`.
3. Execute the SQL script.
4. Verify that the database and table have been created.

## Database Configuration

Configure your local MySQL connection in the Spring datasource configuration.

Update the database URL, username, and password according to your local MySQL setup.

**Security note:** Never upload real database credentials or your `.env` file to a public repository.

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/sohelkhan006/insurance-claim-management-system.git
```

### 2. Open the Project

Open the project in IntelliJ IDEA and load the Maven dependencies.

### 3. Configure MySQL

Execute the SQL script and configure your local database credentials.

### 4. Build the Project

Run:

```bash
mvn clean package
```

### 5. Deploy on Apache Tomcat

Copy the generated WAR file:

```text
target/insurance-claim-management.war
```

Into the Tomcat `webapps` directory and start the Tomcat server.

### 6. Open the Application

```text
http://localhost:8080/insurance-claim-management/claims
```

## Concepts Implemented

- Spring MVC architecture.
- DispatcherServlet request handling.
- Controller and DAO layers.
- Spring JDBC and JdbcTemplate.
- MySQL database connectivity.
- CRUD operations.
- Parameterized SQL queries.
- RowMapper for mapping database records.
- Form validation.
- Maven project configuration.
- JSP and JSTL integration.

## Future Enhancements

- Staff login and authentication.
- Role-based access control.
- Claim document uploads.
- Pagination and advanced filtering.
- Claim approval history.
- Downloadable claim reports.

## Author

**Sohel Khan**

Computer Engineering Student | Java Full Stack Developer

- GitHub: [sohelkhan006](https://github.com/sohelkhan006)
- Portfolio: [My Portfolio](https://soheldevportfolio.netlify.app)

---

**Note:** This project is developed for educational purposes and uses dummy insurance claim data. It is not intended for processing real insurance claims.

⭐ If you find this project useful, consider giving the repository a star!