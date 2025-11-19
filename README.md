---
output:
  html_document: default
---

# Cyber Security Analysis

This project is built using the **`ProjectTemplate`** R package structure to ensure a consistent, reproducible, and easy-to-navigate environment for data analysis. The primary goal of this project is to investigate aspects of the FutureLearn data that you feel would be of interest to
a provider of the course.

---

## Project Directory Structure

    ├── cyber-security-analysis/  <-- The main folder containing the entire project.
    └── README.md     <-- This file: overview and setup instructions. 
    └── project.Rproj <-- RStudio project file.
    └── renv.lock     <-- The status of this project library is recorded in this file.
    └── GitLog.txt    <-- the contents of local Git repository for this project.
    │
    └── data/         <-- Stores raw data 
    └── cache/        <-- RData files for fast reloading. 
    └── lib/          <-- Utility R scripts sourced first. 
    └── munge/        <-- Contains R scripts for data cleaning, manipulation, and transformation (Munging).
      ── 01-A.R       <-- Preprocessing scripts.
    │
    └── src/          <-- Core modeling and analysis scripts. 
      ── 01-A.R       <-- Statistical analysis scripts.
    │
    └── reports/      <-- containing the .Rmd file used to create the analysis report.
      ── reports.Rmd  <-- Rmarkdown for reports.
  
  or
  
  | Directory/File | Type | Description |
  | :--- | :--- | :--- |
  | `cyber-security-analysis/` | Directory | The **main project folder**. |
  | **`README.md`** | File | The **main documentation file** (knit from this Rmd). |
  | **`project.Rproj`** | File | The **RStudio project file**. |
  | **`renv.lock`** | File | Records the **exact package versions** needed for reproducibility (`renv` status). |
  | **`GitLog.txt`** | File | Contains the **local Git repository history** for tracking changes. |
  | `data/` | Directory | Stores **raw data** files (loaded automatically by `ProjectTemplate`). |
  | `cache/` | Directory | Used for storing **RData files** (intermediate objects) for fast reloading. |
  | `lib/` | Directory | Holds **utility R scripts** (custom functions) that are sourced first. |
  | `munge/` | Directory | Contains R scripts for **data cleaning, manipulation, and transformation**. |
  | `src/` | Directory | Location for **core modeling and analysis scripts**. |
  | `reports/` | Directory | Contains the R Markdown file used to create the final analysis report. |

---

## Project Setup Instructions

### Prerequisites

You need **R** and the **`ProjectTemplate`** package installed.

1.  **Install R:** Download and install R from CRAN.
2.  **Install `ProjectTemplate`:** Open R or RStudio and run the following command:

    ```R
    install.packages("ProjectTemplate")
    ```

### Setting Up the Environment

1.  **Clone the Repository:**

    ```bash
    git clone [https://github.com/FauziThok/cyber-security-analysis.git](https://github.com/FauziThok/cyber-security-analysis.git)
    cd cyber-security-analysis
    ```
2.  **Load the Project:** Open R or RStudio and run the following command to load the project, which automatically loads and preprocesses data and source files.

    ```R
    # Ensure you are in the cyber-security-analysis directory
    ProjectTemplate::load.project()
    ```

    **Note:** The `load.project()` function will automatically load data from `data/`, restore cached objects from `cache/`, and import libraries specified in the `config/` directory.

---

## Project Execution Instructions

The project's main analyses are located in the **`src/`** directory.

### Running the Analysis

To reproduce the full analysis, you should execute the scripts in the `src/` directory.

1.  **Open R/RStudio.**
2.  **Load the project** (if not already done):

    ```R
    ProjectTemplate::load.project()
    ```
3.  **Run the main analysis script(s):**

    ```R
    source("src/01_eda.R")
    ```

### Key Scripts and Outputs

| Script Location | Description | Expected Output Location |
| :--- | :--- | :--- |
| `munge/01-A.R` | Cleans and pre-processes the raw data. | Saved to `cache/` (e.g., `clean_data.RData`) |
| `src/eda.R` | Generates summary statistics and initial plots. | Saved to `graphs/` |