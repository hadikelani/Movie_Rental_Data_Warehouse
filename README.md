# Movie Rental Data Warehouse

## Project Overview

This project designs and implements a data warehouse for the Sakila movie rental database using dimensional modeling and ETL techniques.

## Objectives

- Design a dimensional model for movie rental analysis.
- Extract, transform, and load operational data.
- Validate data quality and consistency.
- Answer business questions using SQL.
- Visualize analytical results.

## Tools and Technologies

- MySQL Server
- MySQL Workbench
- Python
- Pandas
- SQLAlchemy
- PyMySQL
- Matplotlib
- Jupyter Notebook
- Visual Studio Code
- Draw.io

## Dimensional Model

The project uses a Fact Constellation Schema containing:

- 2 Fact Tables
- 6 Dimension Tables
- 1 Bridge Table
- 13 Relationships

## Project Structure

- source/: Original SQL database.
- documentation/: Project report.
- diagrams/: Dimensional model diagram.
- sql/: Warehouse creation and business queries.
- notebooks/: ETL implementation and analysis.
- visualizations/: Generated charts.
- requirements.txt: Required Python libraries.


## Results

- Extracted Tables: 13
- Warehouse Tables: 9
- Rental Transactions: 16,044
- Payment Transactions: 16,044
- Total Revenue: 67,406.56
- Business Questions: 8
- SQL Queries: 11
- Visualizations: 10
