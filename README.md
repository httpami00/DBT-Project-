# 🏠 Airbnb End-to-End Data Engineering Project

## 📋 Overview

This project implements a complete end-to-end **data engineering pipeline for Airbnb data using Snowflake and dbt (Data Build Tool)**.

The project demonstrates data warehousing, data transformation, data quality testing, incremental loading, historical data tracking, and analytics-ready data modeling using a **Medallion Architecture (Bronze → Silver → Gold)**.

The pipeline processes three main Airbnb datasets:

* 🏨 Listings
* 👤 Hosts
* 📅 Bookings

The raw data is loaded into **Snowflake staging tables** and transformed using dbt into structured Bronze, Silver, and Gold layers.

---

## 🏗️ Architecture

### Data Flow

```text
Source Data (CSV)
        ↓
Snowflake STAGING
        ↓
┌─────────────────────┐
│    BRONZE LAYER     │
│   Raw / Minimal     │
│   Transformations   │
└──────────┬──────────┘
           ↓
┌─────────────────────┐
│    SILVER LAYER     │
│ Cleaned & Standardized│
└──────────┬──────────┘
           ↓
┌─────────────────────┐
│     GOLD LAYER      │
│  Analytics-Ready    │
│       Data          │
└──────────┬──────────┘
           ↓
    Analytics / BI
```

### Technology Stack

* **Cloud Data Warehouse:** Snowflake
* **Transformation Layer:** dbt (Data Build Tool)
* **Programming Language:** Python 3.12+
* **Query Language:** SQL
* **Templating:** Jinja
* **Version Control:** Git & GitHub

### Key dbt Features

* Incremental models
* Snapshots (SCD Type 2)
* Custom macros
* Jinja templating
* Ephemeral models
* Data quality testing
* Source definitions
* Data lineage
* Documentation

---

# 📊 Data Model

The project follows a **Medallion Architecture** consisting of Bronze, Silver, and Gold layers.

## 🥉 Bronze Layer — Raw Data

The Bronze layer contains data loaded from Snowflake staging tables with minimal transformations.

### Models

* `bronze_bookings` — Raw booking transactions
* `bronze_hosts` — Raw host information
* `bronze_listings` — Raw property listings

### Purpose

* Preserve source data
* Perform basic transformations
* Create a reliable foundation for downstream models
* Support incremental data processing

---

## 🥈 Silver Layer — Cleaned Data

The Silver layer contains cleaned, standardized, and enriched datasets.

### Models

* `silver_bookings` — Validated booking records
* `silver_hosts` — Enhanced host information
* `silver_listings` — Standardized listing information with price categorization

### Transformations

* Data cleaning
* Data type standardization
* Null handling
* Derived columns
* Business logic
* Price categorization
* Booking amount calculations
* Host data enrichment

---

## 🥇 Gold Layer — Analytics-Ready Data

The Gold layer contains business-ready datasets optimized for analytics.

### Models

* `fact` — Fact table for analytical modeling
* `obt` — One Big Table joining bookings, listings, and hosts

### Ephemeral Models

The Gold layer also contains ephemeral models used for intermediate transformations:

* `bookings`
* `hosts`
* `listings`

---

# 📸 Snapshots — SCD Type 2

The project uses **dbt Snapshots** to track historical changes in data.

Snapshots implement **Slowly Changing Dimensions Type 2 (SCD Type 2)**.

### Snapshot Models

* `dim_bookings` — Historical booking changes
* `dim_hosts` — Historical host changes
* `dim_listings` — Historical listing changes

Snapshots preserve previous versions of records and allow point-in-time analysis.

They can be used to determine:

* When a record changed
* What the previous value was
* What the current value is
* The validity period of a record

---

# 📁 Project Structure

```text
DBT-Project-/
│
├── README.md
├── pyproject.toml
│
└── dbt_snowflake_project/
    │
    ├── dbt_project.yml
    │
    ├── models/
    │   │
    │   ├── sources/
    │   │   └── sources.yml
    │   │
    │   ├── bronze/
    │   │   ├── bronze_bookings.sql
    │   │   ├── bronze_hosts.sql
    │   │   └── bronze_listings.sql
    │   │
    │   ├── silver/
    │   │   ├── silver_bookings.sql
    │   │   ├── silver_hosts.sql
    │   │   └── silver_listings.sql
    │   │
    │   └── gold/
    │       ├── fact.sql
    │       ├── obt.sql
    │       │
    │       └── ephemeral/
    │           ├── bookings.sql
    │           ├── hosts.sql
    │           └── listings.sql
    │
    ├── macros/
    │   ├── generate_schema_name.sql
    │   ├── multiply.sql
    │   ├── tag.sql
    │   └── trimmer.sql
    │
    ├── analyses/
    │   ├── explore.sql
    │   ├── if_else.sql
    │   └── loop.sql
    │
    ├── snapshots/
    │   ├── dim_bookings.yml
    │   ├── dim_hosts.yml
    │   └── dim_listings.yml
    │
    ├── tests/
    │   └── source_tests.sql
    │
    └── seeds/
```

---

# 🚀 Getting Started

## Prerequisites

Before running this project, make sure you have:

* A **Snowflake account**
* Python **3.12+**
* dbt Core
* dbt Snowflake adapter
* Git
* A Snowflake warehouse

---

# ⚙️ Installation

## 1. Clone the Repository

```bash
git clone <repository-url>
cd DBT-Project-
```

## 2. Create a Virtual Environment

### Windows PowerShell

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

### Linux / macOS

```bash
python3 -m venv .venv
source .venv/bin/activate
```

## 3. Install Dependencies

Using pip:

```bash
pip install -r requirements.txt
```

Or using the project configuration:

```bash
pip install -e .
```

### Core Dependencies

* `dbt-core`
* `dbt-snowflake`
* `sqlfmt`

---

# ❄️ Snowflake Setup

The project uses **Snowflake as the cloud data warehouse**.

The database is organized into the following schemas:

```text
AIRBNB
│
├── STAGING
├── BRONZE
├── SILVER
└── GOLD
```

### Source Tables

The Airbnb source data is loaded into Snowflake staging tables:

```text
AIRBNB.STAGING.BOOKINGS
AIRBNB.STAGING.HOSTS
AIRBNB.STAGING.LISTINGS
```

These staging tables act as the source for the dbt transformation pipeline.

---

# 🔑 Configure dbt Connection

Create a dbt profile at:

```text
~/.dbt/profiles.yml
```

Example:

```yaml
dbt_snowflake_project:
  outputs:
    dev:
      type: snowflake
      account: <your-account-identifier>
      user: <your-username>
      password: <your-password>
      role: ACCOUNTADMIN
      database: AIRBNB
      warehouse: COMPUTE_WH
      schema: DBT_SCHEMA
      threads: 4

  target: dev
```

> ⚠️ **Important:** Never commit your actual `profiles.yml` containing Snowflake credentials to GitHub.

Use environment variables or a sample profile configuration instead.

---

# 🔧 Usage

Navigate to the dbt project:

```bash
cd dbt_snowflake_project
```

## 1. Test Snowflake Connection

```bash
dbt debug
```

## 2. Install dbt Dependencies

```bash
dbt deps
```

## 3. Run All Models

```bash
dbt run
```

## 4. Run Bronze Models

```bash
dbt run --select bronze.*
```

## 5. Run Silver Models

```bash
dbt run --select silver.*
```

## 6. Run Gold Models

```bash
dbt run --select gold.*
```

## 7. Run Tests

```bash
dbt test
```

## 8. Run Snapshots

```bash
dbt snapshot
```

## 9. Generate Documentation

```bash
dbt docs generate
dbt docs serve
```

## 10. Build Everything

```bash
dbt build
```

---

# 🎯 Key Features

## 1. Incremental Loading

The Bronze and Silver models use **incremental materialization** to process new or changed data instead of rebuilding the entire table.

Example:

```sql
{{ config(materialized='incremental') }}

{% if is_incremental() %}

WHERE CREATED_AT >
(
    SELECT COALESCE(
        MAX(CREATED_AT),
        '1900-01-01'
    )
    FROM {{ this }}
)

{% endif %}
```

### Benefits

* Reduces processing time
* Avoids unnecessary data processing
* Improves pipeline efficiency
* Supports scalable data processing

To completely rebuild an incremental model:

```bash
dbt run --full-refresh
```

---

## 2. Custom Macros

The project uses reusable dbt macros for common transformation logic.

### `multiply.sql`

Provides reusable multiplication and calculation logic.

### `tag.sql`

Categorizes listing prices into different price ranges.

Example:

```sql
{{ tag('CAST(PRICE_PER_NIGHT AS INT)') }} AS PRICE_PER_NIGHT_TAG
```

### `trimmer.sql`

Provides reusable string-cleaning functionality.

### `generate_schema_name.sql`

Customizes schema naming and organizes models into:

```text
AIRBNB.BRONZE.*
AIRBNB.SILVER.*
AIRBNB.GOLD.*
```

---

## 3. Dynamic SQL Generation

The Gold OBT model uses **Jinja templating and loops** to generate dynamic SQL.

Example:

```sql
{% set configs = [...] %}

SELECT

{% for config in configs %}
    ...
{% endfor %}
```

This approach helps:

* Reduce repetitive SQL
* Improve maintainability
* Make transformations reusable
* Simplify complex SQL queries

---

## 4. Slowly Changing Dimensions — SCD Type 2

The project uses dbt Snapshots to implement **Slowly Changing Dimensions Type 2**.

Historical versions of records are preserved when changes occur.

This makes it possible to answer questions such as:

* When did a record change?
* What was the previous value?
* What is the current value?
* What was the value at a particular point in time?

---

## 5. Schema Organization

The project separates models into different Snowflake schemas according to the Medallion Architecture:

```text
AIRBNB.BRONZE.*
AIRBNB.SILVER.*
AIRBNB.GOLD.*
```

This provides a clear separation between raw, cleaned, and analytics-ready data.

---

## 6. Ephemeral Models

Ephemeral models are used for intermediate transformations.

They are not created as independent tables in Snowflake. Instead, dbt incorporates their SQL into downstream models.

Example:

```text
Ephemeral Models
      ↓
     OBT
      ↓
 Analytics
```

---

# 📈 Data Quality

The project uses dbt testing to validate data quality.

### Testing Strategy

* Source data validation
* Unique key checks
* Not-null checks
* Referential integrity checks
* Custom SQL tests
* Business rule validation

Run all tests using:

```bash
dbt test
```

---

# 🔗 Data Lineage

dbt automatically tracks dependencies between sources and models.

The project follows:

```text
STAGING
   ↓
BRONZE
   ↓
SILVER
   ↓
GOLD
```

The lineage graph helps identify:

* Upstream dependencies
* Downstream dependencies
* Model relationships
* Source-to-consumption flow

---

# 🔐 Security & Best Practices

## Credential Management

Snowflake credentials should never be committed to GitHub.

Recommended practices:

* Keep `profiles.yml` outside the repository
* Use environment variables for sensitive information
* Use a sample profile configuration
* Add sensitive files to `.gitignore`

Example:

```text
profiles.yml
.env
.venv/
target/
dbt_packages/
logs/
```

## Code Quality

The project follows practices such as:

* SQL formatting
* Modular dbt models
* Reusable macros
* Version control using Git
* Data quality testing
* Layered data architecture

---

# ⚡ Performance Optimization

The project uses several approaches to improve performance.

### Incremental Models

Only new or changed records are processed.

### Ephemeral Models

Intermediate transformations are not unnecessarily materialized as separate Snowflake objects.

### Layered Architecture

The Bronze, Silver, and Gold layers separate different transformation stages, making the pipeline easier to maintain and optimize.

### Snowflake

Snowflake provides scalable cloud-based compute and storage for analytical workloads.

---

# 📊 Final Data Flow

```text
                 SOURCE CSV DATA
                        │
                        ▼
              ┌──────────────────┐
              │ SNOWFLAKE STAGING│
              └────────┬─────────┘
                       │
                       ▼
              ┌──────────────────┐
              │   BRONZE LAYER   │
              │     Raw Data     │
              └────────┬─────────┘
                       │
                       ▼
              ┌──────────────────┐
              │   SILVER LAYER   │
              │  Cleaned Data    │
              └────────┬─────────┘
                       │
                       ▼
              ┌──────────────────┐
              │    GOLD LAYER    │
              │ Analytics Ready  │
              └────────┬─────────┘
                       │
                       ▼
                 ANALYTICS / BI
```

---

# 🛠️ Technologies Used

```text
Python 3.12+
SQL
Snowflake
dbt Core
dbt-Snowflake
Jinja
Git
GitHub
```

---

# 🎓 Key Learning Outcomes

This project demonstrates practical experience with:

* Snowflake data warehousing
* dbt development
* Medallion Architecture
* Bronze, Silver, and Gold layers
* Incremental data loading
* Slowly Changing Dimensions (SCD Type 2)
* dbt Snapshots
* Custom dbt macros
* Jinja templating
* Ephemeral models
* SQL transformations
* Data quality testing
* Data lineage
* Git and GitHub
* Analytics-ready data modeling

---

# 📚 Additional Resources

* **dbt Documentation:** https://docs.getdbt.com/
* **Snowflake Documentation:** https://docs.snowflake.com/
* **dbt Best Practices:** https://docs.getdbt.com/guides/best-practices

---

# 🤝 Contributing

1. Fork the repository
2. Create a feature branch:

```bash
git checkout -b feature/AmazingFeature
```

3. Commit your changes:

```bash
git commit -m "Add some AmazingFeature"
```

4. Push the branch:

```bash
git push origin feature/AmazingFeature
```

5. Open a Pull Request

---

# 📝 License

This project is part of a data engineering portfolio demonstration.

---

# 👤 Author

**Amrit Kaur**

### Project

**Airbnb End-to-End Data Engineering Pipeline**

### Technologies

**Snowflake | dbt | SQL | Python | Git/GitHub**

---

# 🐛 Troubleshooting

## Connection Error

If `dbt debug` fails:

* Verify Snowflake credentials
* Check the Snowflake account identifier
* Verify username and password
* Ensure the warehouse is available
* Check database and schema configuration

Run:

```bash
dbt debug
```

---

## Compilation Error

Check:

* Jinja syntax
* SQL syntax
* Model dependencies
* Macro definitions
* Source definitions

You can also run:

```bash
dbt compile
```

---

## Incremental Load Issues

If an incremental model needs to be completely rebuilt:

```bash
dbt run --full-refresh
```

Also verify that the incremental filter is using the correct timestamp/date column.

---

