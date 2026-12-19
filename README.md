# Global Population & Geographic Insights Using SQL

## Sapphire IQ SQL Project

### Project Overview
This project focuses on analysing global population and geographical information using SQL and the MySQL World Database. It demonstrates practical SQL skills, including data retrieval, joins, aggregate functions, advanced queries, stored procedures, triggers and audit logging.

### Technologies Used
- **Database:** MySQL 8.0
- **IDE:** MySQL Workbench
- **Language:** SQL
- **Dataset:** World Database

### Database Structure
The project uses three main tables:

| Table | Description |
|---|---|
| `country` | Country details, continents, regions and population |
| `city` | City details, country codes and population |
| `countrylanguage` | Languages spoken and their official status |

### Project Objectives

#### 1. Basic SQL Queries
- Display all countries.
- Retrieve the first 10 countries with population.
- Filter countries by continent.
- Find cities with populations above 5 million.

#### 2. Joins and Relationships
- Retrieve cities with their country names.
- Display countries and their capital cities.
- Generate country, city and language reports.
- Find countries without city information.

#### 3. Aggregate Functions
- Count countries per continent.
- Calculate total population per continent.
- Calculate average country population.
- Find continents with populations above 500 million.

#### 4. Advanced Filtering and Ranking
- Find countries with populations above 100 million.
- Rank the top five populated countries in each continent.
- Calculate each country's percentage contribution to its continent.
- Find countries above their continent's average population.

#### 5. Stored Procedures
- List countries by selected continent.
- Retrieve the top five cities for a selected country.
- Count official languages per country.
- Generate population summaries for a selected continent.

#### 6. Triggers and Audit Logging
- Create a city population audit table.
- Create a trigger to record population changes.
- Update city population and verify audit records.
- Generate a complete population change history report.

### SQL Concepts Demonstrated
- SELECT, WHERE, ORDER BY and LIMIT
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- COUNT(), SUM(), AVG(), MIN() and MAX()
- Subqueries and window functions
- ROW_NUMBER() and OVER()
- Stored procedures and parameters
- Triggers and OLD/NEW references
- Audit logging

### How to Run the Project

1. Install MySQL Server 8.0 and MySQL Workbench.
2. Import the World Database SQL file.
3. Open the project SQL script in MySQL Workbench.
4. Select the `world` database.
5. Execute the SQL queries in sequential order.
6. Execute stored procedures using their respective `CALL` statements.
7. Verify trigger functionality by updating a city's population.
8. Check the audit table for recorded changes.

### Project File
`Sapphire_IQ_Global_Population_Geographic_Insights.sql`

### Expected Outcome
The project demonstrates how SQL can be used to analyse geographical and population datasets, establish relationships between tables, perform advanced data analysis and automate database operations through stored procedures and triggers.

### Conclusion
This project provided practical experience with relational databases and SQL-based data analysis. It strengthened understanding of database relationships, aggregation, ranking, stored procedures, triggers and audit management.

---

**Project:** Global Population & Geographic Insights Using SQL  
**Organization:** Sapphire IQ  
**Database Platform:** MySQL 8.0
