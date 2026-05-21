
# Police Incident Data Analysis

## Project Overview
This project analyzes police incident records using PostgreSQL, SQL, and Tableau to identify patterns in incident activity, incident categories, and geographic distribution.

The analysis focuses on answering three key questions:

- **WHEN** do incidents occur most frequently?
- **WHAT** types of incidents occur most often?
- **WHERE** are incidents geographically concentrated?

The project includes SQL-based exploratory analysis and interactive Tableau dashboards for visualization and storytelling.

---

## Tools & Technologies
- PostgreSQL
- SQL
- Tableau
- Tableau Public
- GitHub

---

## Dataset
Police Incident Dataset containing incident details such as:
- Incident time
- Incident type
- Priority level
- City
- Zip code
- Geographic coordinates

Dataset Source: [Police Dispatched Incidents Dataset](https://catalog.data.gov/dataset/police-dispatched-incidents)
---

# Dashboard 1 – Time Analysis

This dashboard analyzes temporal patterns in police incidents.

### Key Insights
- Peak incident hour occurs during the afternoon
- Friday recorded the highest incident volume
- Incident trends increased over recent years

### Dashboard Preview
![Dashboard 1](dashboard1_time_analysis.png)

---

# Dashboard 2 – Incident Type & Priority Analysis

This dashboard explores the most common incident categories and high-priority incidents.

### Key Insights
- Traffic/Transportation incidents were the most common category
- High-priority incidents were concentrated within specific categories
- Priority distribution highlighted operational workload patterns

### Dashboard Preview
![Dashboard 2](dashboard2_incident_analysis.png)

---

# Dashboard 3 – Location Analysis

This dashboard visualizes the geographic concentration of incidents.

### Key Insights
- Certain cities and zip codes showed significantly higher incident density
- Geographic hotspots were identified using map visualizations
- Spatial analysis supports resource allocation planning

### Dashboard Preview
![Dashboard 3](dashboard3_location_analysis.png)

---

# SQL Analysis
The project includes SQL queries for:
- Time-based analysis
- Incident type analysis
- Priority analysis
- Geographic analysis

SQL queries are available in:
```text
sql_queries.sql
```

---

# Tableau Dashboard
Interactive Tableau Public Dashboard:

https://public.tableau.com/views/PoliceIncidentDataAnalysisProject/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link


---

# Project Structure

```text
police-incident-analysis
│
├── dashboard1_time_analysis.png
├── dashboard2_incident_analysis.png
├── dashboard3_location_analysis.png
│
├── police_incident_dashboard.twbx
│
├── sql_queries.sql
│
└── README.md
```

---

# Author
Manasa Veena Are
```
