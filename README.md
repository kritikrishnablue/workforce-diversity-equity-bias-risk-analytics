🧑‍💼 Workforce Diversity, Equity & Bias Risk Analytics

📊 EEO-1 2023 | Workforce Intelligence & Bias Diagnostics System

🧠 Executive Summary

This project builds a workforce diversity, equity, and bias risk intelligence system using EEO-1 2023 public workforce data.

Instead of reporting demographic percentages in isolation, the system answers:

🟢 How diverse is the workforce across race and gender?

🟢 Where do structural representation imbalances exist?

🟢 Which organizations or clusters exhibit elevated bias risk?

🟢 How do workforce composition patterns correlate with dominance and inequality metrics?

The output is an executive-ready DEI risk analytics framework built using Python, SQL, and Tableau.

🏗️ System Architecture
EEO-1 2023 Raw Data (Excel)
        ↓
Data Cleaning & Normalization (Excel / Python)
        ↓
Python Analytics Engine
        - Diversity metrics
        - Correlation analysis
        - PCA & clustering
        ↓
SQL / Feature Tables
        - Industry benchmarks
        - Bias indicators
        ↓
Tableau Intelligence Layer
        - Workforce distribution
        - Bias risk visualization
        - Cluster diagnostics


This is a workforce intelligence pipeline, not a static DEI report.

🧮 Layer 1 — Data Preparation & Cleaning
Raw Data Source

📂 EEO-1 2023 Public Use File

Workforce composition by:

Race

Gender

Industry

Employer size

Processing Steps

🔵 Cleaned raw Excel files for consistency

🔵 Standardized percentage metrics

🔵 Removed structural inconsistencies

🔵 Created analysis-ready datasets for Python and SQL

Raw demographic data is not analysis-ready without these steps.

🐍 Layer 2 — Python Diversity & Bias Analytics Engine

Python acts as the primary analytical engine.

Key Metrics Engineered

🟢 Percentage representation by race

🟢 Percentage women / men

🟢 Absolute gender gap

🟢 Race dominance indicators

🟢 Log-transformed workforce size

📈 Correlation Analysis (Diversity Metrics)

The correlation matrix reveals:

🔴 Strong negative correlation between dominant and minority groups

🔴 High inverse relationship between gender representation variables

🟠 Meaningful associations between race dominance and gender gaps

This surfaces structural imbalance patterns, not just surface diversity.

📊 Distribution Analysis

Log Total Employment

🟢 Workforce size is highly skewed

🟢 Log transformation is required for meaningful comparison

% Women Distribution

🟢 Clear clustering around under-representation

🟢 Long tail indicating gender-heavy concentration in limited segments

📉 Layer 3 — PCA & Workforce Clustering

Principal Component Analysis (PCA) is used to:

Reduce dimensionality of diversity metrics

Identify latent structure in workforce composition

Enable clustering without biasing on a single attribute

PCA Cluster Map Insights

🔵 Distinct workforce archetypes emerge

🔵 Some clusters show high dominance + high gender gap

🔵 Others represent more balanced but smaller workforce profiles

These clusters act as bias risk signals, not labels.

🗄️ Layer 4 — SQL / Benchmark Feature Tables

SQL is used to:

🔵 Store cleaned and engineered metrics

🔵 Create industry-level benchmarks

🔵 Enable dashboard-ready feature tables

Key tables include:

Industry diversity benchmarks

Bias risk indicators

PCA cluster assignments

This allows scalable comparison across industries and firms.

📊 Layer 5 — Tableau Workforce Intelligence Dashboard

The Tableau dashboard is designed for policy, HR, and leadership stakeholders.

Core Dashboard Views

🟠 Workforce composition by race and gender

🟠 Gender gap distribution

🟠 Race dominance vs workforce size

🟠 PCA-based workforce clusters

These visuals are diagnostic, not decorative.

🕳️ Bias & Equity Risk Diagnostics

Identified structural risk patterns include:

🔴 High race dominance aligned with low minority representation

🔴 Persistent gender gaps across large employers

🔴 Clustered bias patterns rather than isolated outliers

Bias is shown as systemic structure, not individual failure.

🎯 Business & Policy Insights Enabled

🟢 Identify high-risk industries for DEI intervention

🟢 Benchmark firms against industry diversity baselines

🟢 Prioritize audits based on structural risk, not headlines

🟢 Support evidence-based workforce equity strategies

🛠️ Technologies Used
Analytics

🔵 Python (Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn)

🔵 SQL (feature tables, benchmarks)

Visualization

🟠 Tableau (interactive dashboards)

Techniques

🔵 Correlation analysis

🔵 Distribution diagnostics

🔵 PCA & clustering

🔵 Bias risk engineering

📁 Project Structure
data/raw/            → EEO-1 2023 raw Excel files
data/processed/        → cleaned & normalized datasets
python/              → analytics & modeling notebook
sql/                 → benchmark & feature tables
tableau/             → workforce intelligence dashboards

🧾 Final Note

This project is structured as a workforce intelligence and bias risk system, not a diversity scorecard.

The emphasis is on:

🟢 Structural patterns over surface metrics

🟢 Diagnostics over declarations

🟢 Evidence over narratives

🟢 Diagnostics over declarations

🟢 Evidence over narratives
