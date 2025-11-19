# Cyber Security Analysis

This project investigates aspects of learner engagement and progression within the "Cyber Security: Safety at Home, Online, and in Life" MOOC developed by Newcastle University and provided by FutureLearn. The analysis uses best practices, including the CRISP-DM framework, to derive insights for the course provider.

---

## Project Directory Structure

The project directory is organized as follows:
  
  | Directory/File | Type | Description |
  | :--- | :--- | :--- |
  | **`cyber-security-analysis/`** | Main Directory | The main project folder. |
  | `cache/` | Subdirectory | Stores RData files for fast reloading. |
  | `config/` | Subdirectory | Contains configuration files for the project. |
  | `data/` | Subdirectory | Stores raw data files. |
  | `graphs/` | Subdirectory | Stores generated plots and visualizations. |
  | `munge/` | Subdirectory | Contains R scripts for data cleaning, manipulation, and transformation (Munging). |
  | `renv/` | Subdirectory | Contains files related to the `renv` package for managing R package versions. |
  | `reports/` | Subdirectory | Contains the R Markdown file used to create the final analysis report. |
  | `src/` | Subdirectory | Contains R scripts for data analysis and modeling. |
  | **`README.md`** | File | The main documentation file. |
  | **`project.Rproj`** | File | The RStudio project file. |
  | **`cyber-security-analysis.lock`** | File | Records the exact versions of every R package and dependencies used. |
  | **`GitLog.txt`** | File | Contains the local Git repository history (generated via `git log`). |

---

## Project Setup

### 1. Prerequisites

You need **R** and the **`ProjectTemplate`** package installed.

1.  **Install R:** Download and install R from CRAN.
2.  **Install `ProjectTemplate`:** Open R or RStudio and run the following command:

    ```R
    install.packages("ProjectTemplate")
    ```

### 2. Setting Up the Environment

1.  **Clone the Repository**

    ```bash
    git clone "https://github.com/FauziThok/cyber-security-analysis.git"
    ```
    or extract the provided ZIP file to your desired location.

2. **Navigate to the Project Directory**

    ```bash
    cd cyber-security-analysis
    ```
    
3. **Restore the Project Library**

    Open RStudio (by clicking the .Rproj file) and run this command to install the required package versions from the renv.lock file:

    ```R
    renv::restore()
    ```

4.  **Load the Library and Project** 

    Open R or RStudio and run the following command to load the library and project, which automatically loads cached data and configurations:

    ```R
    # load the library and project
    library(ProjectTemplate)
    load.project()
    ```

    **Note:** The `load.project()` function will automatically load data from `data/`, restore cached objects from `cache/`, and import libraries specified in the `config/` directory.

---

## Project Execution 

The analysis is executed in two main stages: running the analysis scripts and generating the final report.

### 1. Running the Analysis

To reproduce the full analysis, you should execute the scripts in the `src/` directory.

```R
# Run the exploratory data analysis script
source("src/eda.R")
```
    
This will execute all necessary data processing, analysis, and visualization steps, saving outputs to the appropriate directories (`graphs/` and `cache/`).

### 2. Generating the report
To generate the final report, knit the R Markdown file located in the `reports/` directory:

  1. Open `reports/cyber_security_analysis_report.Rmd` in RStudio.
  
  2. Click the "Knit" button to generate the final analysis report in HTML or PDF format.

### 3. Key Scripts and Outputs

| Script Location | Description | Output Location |
| :--- | :--- | :--- |
| `munge/01-A.R` | Cleans and pre-processes the raw data. | Saved to `cache/` (e.g., `clean_data.RData`) |
| `src/eda.R` | Generates summary statistics and initial plots. | Saved to `graphs/` |