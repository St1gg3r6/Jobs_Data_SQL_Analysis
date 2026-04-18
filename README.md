# Jobs Data SQL Analysis

This repository contains a PostgreSQL-based data model and analysis queries for job postings and skills data.

## Repository structure

- `csv_files/` - source CSV files for table load
- `sql_load/1_create_database.sql` - create the `sql_course` database
- `sql_load/2_create_tables.sql` - create dimension and fact tables
- `sql_load/3_modify_tables.sql` - load CSV data into tables
- `top_paying_jobs.sql` - sample query for top-paying data analyst jobs
- `top_paying_skills.sql` - query for top-paying skills
- `top_paying_jobs_skills.sql` - combined job + skills pay analysis
- `most_optimal_skills.sql` - likely query for high-demand or optimal skills
- `in_demand_skills.sql` - query for in-demand skills

## Setup

1. Create the database:
   - Run `sql_load/1_create_database.sql` in PostgreSQL.
2. Create the tables:
   - Run `sql_load/2_create_tables.sql` against the `sql_course` database.
3. Load data from CSVs:
   - Update `sql_load/3_modify_tables.sql` with the correct absolute CSV file paths if needed.
   - Use `COPY` or `\copy` in `psql` to load `company_dim`, `skills_dim`, `job_postings_fact`, and `skills_job_dim`.

## Notes

- The model uses a star-schema style design with `company_dim`, `skills_dim`, `job_postings_fact`, and `skills_job_dim`.
- The query files are example analytics reports built from the loaded job postings and skills data.
- If you encounter permission issues loading CSVs, run the `COPY` commands from within `psql` and ensure the file paths are accessible.
