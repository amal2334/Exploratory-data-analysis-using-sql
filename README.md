<h1 align="center">Layoffs Data Cleaning and Exploratory Analysis with SQL</h1>

**1. Executive Summary**

This project presents an end-to-end data cleaning and exploratory data analysis (EDA) workflow on a real-world layoffs dataset from 2022. The goal: to extract actionable insights by preparing raw data into a clean, accurate form and examining trends and patterns across companies, industries, and time using SQL. The work demonstrates strong proficiency in SQL data manipulation, window functions, and analytical queries tailored for business context.
#
**2. Business Problem**

The technology and startup sectors experience frequent layoffs impacting economies, workforces, and investment confidence. However, raw layoff data often contains duplicates, inconsistencies, and null values that obscure true patterns. This project addresses the challenge of transforming messy data into reliable insight, aiding stakeholders such as HR analysts, investors, and policymakers in understanding layoff distributions by company size, geography, and industry progression.
#
**3. Methodology**
- **Data Staging**: Created a staging table to protect raw data, enabling iterative cleaning safely.

- **Duplicate Removal**: Leveraged MySQL ROW_NUMBER() window functions partitioned by key company and event attributes to identify and remove duplicate entries.

- **Standardization**: Applied conditional updates and string functions to fix structural inconsistencies like blank industry labels, trailing punctuation in countries, and standardizing naming variants.

- **Data Type Corrections**: Converted textual date strings into proper DATE data types for accurate time-series analysis.

- **Null Handling**: Assessed missing values, opting to keep nulls in numeric fields to maintain data integrity for downstream calculations.

- **Filtering Irrelevant Data**: Removed rows missing critical layoff counts to retain actionable records only.

- **Exploratory Analysis**: Querying max/min layoffs, top impacted companies and locations, yearly and monthly layoff trends, and ranking to uncover business insights.
#
**4. Skills Demonstrated**
- Data cleaning best practices including deduplication, standardization, and type conversion entirely via SQL in MySQL environment.

- Advanced SQL usage such as Common Table Expressions (CTEs), window functions (ROW_NUMBER(), DENSE_RANK()), and aggregations for complex group-wise analysis.

- Domain understanding by mapping layoff percentages, funding amounts, and company stages to organizational impacts.

- Bridging business needs with data processing, preparing clean datasets for visualization and strategic recommendations.
#
**5. Results and Business Recommendations**
- Found startups with 100% layoffs, many post substantial funding rounds, indicating risks in rapid scaling.

- Geographic and industry grouping highlighted concentrated layoffs in tech-heavy and crypto-related sectors.

- Rolling monthly layoff sums revealed temporal spikes likely tied to economic or sector-specific events.

- Recommendations include focusing on early warning signals in startups’ funding and workforce trends, and targeted support in highly affected industries and locations.
#
**6. Next Steps**
- Integrate this clean dataset with Power BI or Tableau dashboards for interactive visualization and stakeholder reporting.

- Extend analysis with sentiment or market data for predictive insights on layoffs.

- Automate data ingestion and cleaning into scheduled ETL pipelines to update insights over time.

- Explore machine learning approaches for forecasting layoffs using expanded feature sets and historical trends.



