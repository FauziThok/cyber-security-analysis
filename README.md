# Cyber Security MOOC Analysis
#### Author: Fauzi .
#### Date: 8 December 2025

---

## Overview

This project investigates a significant drop in learner retention rates observed between the first run and subsequent runs of the MOOC “Cyber Security: Safety at Home, Online, in Life”. Utilizing the CRISP-DM framework, the investigation was conducted in two cycles.

---

## Business Question

The primary objective of this analysis is to answer the following question:

**"How have enrollment and retention trends changed over seven course iterations, and are these changes driven by external factors or internal factors?"**

---

## Project Setup

### 1. Prerequisites

You need **R**, the **`ProjectTemplate`**, and **`renv`** package installed.

1.  **Install R:** Download and install R from CRAN.

2.  **Install `ProjectTemplate`:** Open R or RStudio and run the following command:

    ```R
    install.packages("ProjectTemplate")
    ```
    
3.  **Install `renv`:** In R or RStudio and run the following command:

    ```R
    install.packages("renv")
    ```

### 2. Setting Up the Environment

1.  **Clone the Repository**

    Open the terminal and run:

      ```bash
      git clone "https://github.com/FauziThok/cyber-security-analysis.git"
      ```

    **Note:** The GitHub repository will not be available until the project is marked.
  
    Alternatively, extract the provided ZIP file to your desired location.

2. **Navigate to the Project Directory**
  
    Change your working directory to the project folder. You can do this in the terminal or R console:
    
      ```bash
      cd cyber-security-analysis
      ```

    or

      ```R
      setwd("cyber-security-analysis")
      ```  
    
3. **Restore the Project Library**

    Open the console and run this command to initialize the project environment and restore the specific package versions defined in `renv.lock` file:

      ```R
      renv::init()
      renv::restore()
      ```

4.  **Load the Library and Project (optional)** 

    **Note:** Manual loading is not required to reproduce the analysis if you are simply knitting the report.

    To manually load the project environment, including all libraries, cached data, and configurations, run the following commands in the R console:

      ```R
      # load the library and project
      library(ProjectTemplate)
      load.project()
      ```

    **Details:** The `load.project()` function will automatically load data from `data/`, restore cached objects from `cache/`, and import libraries specified in the `config/` directory.
    
---

## Project Execution 

To reproduce the full analysis and generate the PDF report, follow these steps in RStudio:
  
1. Navigate to `reports/` directory.

2. Open `cyber_security_analysis_report.Rmd` in RStudio.

3. Ensure your R working directory is set to the `reports/` folder (or ensure the knitting root is configured correctly).

4. Click the "**Knit**" button in the RStudio toolbar. This process will execute the analysis pipeline and generate a PDF output in the same directory.

---

## Project Directory Structure

The project directory is organized as follows:
  
  | Directory/File | Type | Description |
  | :--- | :--- | :--- |
  | **`cyber-security-analysis/`** | Main Directory | The main project folder. |
  | `cache/` | Subdirectory | Stores RData files for fast reloading. |
  | `config/` | Subdirectory | Contains configuration files for the project. |
  | `data/` | Subdirectory | Stores raw data files. |
  | `munge/` | Subdirectory | Contains R scripts for data cleaning, manipulation, and transformation (Munging). |
  | `renv/` | Subdirectory | Contains files related to the `renv` package for managing R package versions. |
  | `reports/` | Subdirectory | Contains the R Markdown file used to create the final analysis report and the knitted pdf. |
  | `diagnostics/` | Subdirectory | Currently unused. |
  | `docs/` | Subdirectory | Currently unused. |
  | `graphs/` | Subdirectory | Currently unused. |
  | `lib/` | Subdirectory | Currently unused. |
  | `logs/` | Subdirectory | Currently unused. |
  | `profiling/` | Subdirectory | Currently unused. |
  | `src/` | Subdirectory | Currently unused. |
  | `tests/` | Subdirectory | Currently unused. |
  | **`README.md`** | File | The main documentation file. |
  | **`cyber-security-analysis.Rproj`** | File | The RStudio project file. |
  | **`renv.lock`** | File | Records the exact versions of every R package and dependencies used. |
  | **`GitLog.txt`** | File | Contains the local Git repository history (generated via `git log`). |

## Academic Work & Licensing

This repository contains a project created as coursework for the **Graduate Foundations of Statistics and Data Science (MAS8600)** module, part of the MSc in Data Science at **Newcastle University**.

**Please note:** The code and assets in this repository are for demonstration and portfolio purposes only. They are not licensed for reuse, distribution, or modification. You may not submit this work, or any part of it, as your own for any academic or commercial purpose.

**Copyright (c) 2025 Fauzi - All Rights Reserved.**
