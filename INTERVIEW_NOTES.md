# Interview Notes - Insurance Claim Management System

## Project summary
This is a traditional Spring MVC application (not Spring Boot) that manages insurance claim records using Spring JDBC and MySQL.

## Explain the request flow
1. A user opens a URL in the browser.
2. Spring's DispatcherServlet receives the request.
3. ClaimController handles the request and calls the DAO.
4. ClaimDaoImpl uses JdbcTemplate to execute SQL.
5. MySQL returns the result.
6. The controller returns a JSP view name and model data.
7. The JSP renders the response.

## Important concepts
- **Model:** InsuranceClaim represents a claim and its fields.
- **Controller:** ClaimController handles HTTP requests and validation.
- **DAO:** ClaimDao defines database operations; ClaimDaoImpl implements them.
- **JdbcTemplate:** Spring helper that reduces JDBC boilerplate and manages resource handling.
- **RowMapper:** Maps each SQL result row to an InsuranceClaim object.
- **DispatcherServlet:** Front controller that routes requests to Spring MVC controllers.

## Example endpoints
- GET `/claims` - list/search claims
- GET `/claims/new` - open registration form
- POST `/claims/save` - save a new claim
- GET `/claims/view/{id}` - view one claim
- GET `/claims/edit/{id}` - open edit form
- POST `/claims/update` - update a claim
- POST `/claims/delete/{id}` - delete a claim

## Why use Prepared/parameterized queries?
The DAO passes values separately to JdbcTemplate instead of concatenating user input into SQL. This helps prevent SQL injection and handles parameter binding.

## Current project scope
The basic version supports claim CRUD and status updates. Staff login, file uploads, pagination and approval history are possible future enhancements.
