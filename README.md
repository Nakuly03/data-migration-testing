# Data Migration Testing Project

## Objective
To validate accuracy, completeness, and correctness of data migrated from a legacy system to a new target system using SQL-based reconciliation.

## Tech Stack
- Python
- MySQL
- SQL
- Pandas

## Project Workflow
1. Generated legacy customer data using Python
2. Loaded data into MySQL source tables
3. Migrated data into a new schema with transformations
4. Introduced controlled data impurities for testing
5. Performed validation and reconciliation checks
6. Logged mismatches using exception reporting

## Project Structure
data-migration-testing/
├── data/
├── screenshots/
├── scripts/
├── sql/
├── README.md
└── requirements.txt

## How to Run the Project
1. Run `scripts/create_source_data.py` to generate source data
2. Import CSV into MySQL `source_customer` table
3. Execute SQL scripts in order:
   - 01_create_tables.sql
   - 02_data_migration.sql
   - 03_add_impurities.sql
   - 04_validation_queries.sql
   - 05_exception_reporting.sql
4. Review validation results and exception reports

## Validation Results
Screenshots of validation queries and exception reports are available in the `screenshots/` directory.

## Key Learnings
- Data reconciliation using SQL
- Data quality validation techniques
- Exception handling during data migration
- Real-world migration testing workflow
