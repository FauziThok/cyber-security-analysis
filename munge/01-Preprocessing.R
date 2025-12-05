#-------------------------------------------------------------------------------
#
# Script name: 01-Preprocessing.R
#
# Purpose of script: 
# Combine and preprocess enrolment, step activity, and question response data
# across multiple courses to create a unified dataset for analysis.
#
# Author: Fauzi
#
# Date Created: 28/11/2025
#
# Email: c5028673@newcastle.ac.uk
#
#-------------------------------------------------------------------------------

# 1 SETUP AND INITIALIZATION

all_enrolments        <- list()
all_step_activity     <- list()
all_question_response <- list()
course_ids            <- 1:7

#-------------------------------------------------------------------------------

# 2 LOOP THROUGH COURSES

for (course_id in course_ids) {
  # 2.1 DYNAMIC VARIABLE NAMES
  var_enrolments        <- paste0("cyber.security.", 
                                  course_id, 
                                  "_enrolments")
  var_step_activity     <- paste0("cyber.security.", 
                                  course_id, 
                                  "_step.activity")
  var_question_response <- paste0("cyber.security.", 
                                  course_id, 
                                  "_question.response")
  
  # 2.2 LOAD DATA
  enrolments        <- get(var_enrolments)
  step_activity     <- get(var_step_activity)
  question_response <- get(var_question_response)
  
  # 2.3 APPEND COURSE ID
  enrolments        <- mutate(enrolments, 
                              course_id = paste0("CS", course_id))
  step_activity     <- mutate(step_activity, 
                              course_id = paste0("CS", course_id))
  question_response <- mutate(question_response, 
                              course_id = paste0("CS", course_id))
  
  # 2.4 COLLECT DATAFRAMES
  all_enrolments[[course_id]]        <- enrolments
  all_step_activity[[course_id]]     <- step_activity
  all_question_response[[course_id]] <- question_response
}

#-------------------------------------------------------------------------------

# 3 MERGE DATAFRAMES
df_enrolments_master        <- do.call(rbind, all_enrolments)
df_step_activity_master     <- do.call(rbind, all_step_activity)
df_question_response_master <- do.call(rbind, all_question_response)

#-------------------------------------------------------------------------------

# 4 PREPROCESSING & FEATURE ENGINEERING

# 4.1 FEATURE ENGINEERING FROM ENROLMENTS DATASET
# Select relevant columns
df_enrolments_selected <- select(df_enrolments_master, 
                                 learner_id, 
                                 course_id,
                                 enrolled_at, 
                                 fully_participated_at, 
                                 detected_country, 
                                 gender, 
                                 age_range, 
                                 highest_education_level,
                                 employment_status,
                                 employment_area)

# Clean and mutate columns
df_enrolments_clean <- mutate(df_enrolments_selected,
  # Convert Timestamps
  enrolled_at           = ymd_hms(enrolled_at),
  fully_participated_at = ymd_hms(fully_participated_at),
  
  # Make Completion Flag
  is_completer = !is.na(fully_participated_at),
  
  # Handle Missing Values
  gender                  = replace_na(as.character(gender), "Unknown"),
  age_range               = replace_na(as.character(age_range), "Unknown"),
  highest_education_level = replace_na(as.character(highest_education_level), "Unknown"),
  employment_status       = replace_na(as.character(employment_status), "Unknown"),
  employment_area         = replace_na(as.character(employment_area), "Unknown"),
  detected_country        = case_when(is.na(detected_country) ~ "Unknown",
                                      as.character(detected_country) == "--" ~ "Unknown",
                                      TRUE ~ as.character(detected_country))
  )

# 4.2 FEATURE ENGINEERING FROM STEP ACTIVITY DATASET
# Filter only completed steps
df_activity_filtered <- filter(df_step_activity_master, 
                               !is.na(last_completed_at))

# Group by learner and course
df_activity_grouped  <- group_by(df_activity_filtered, 
                                 learner_id, 
                                 course_id)

# Summary statistics
df_activity_metrics  <- summarise(df_activity_grouped,
                                  total_steps_completed = n_distinct(step),         
                                  week1_steps = n_distinct(step[week_number == 1]),
                                  week2_steps = n_distinct(step[week_number == 2]),
                                  week3_steps = n_distinct(step[week_number == 3]),
                                  .groups = "drop")

# 4.3 FEATURE ENGINEERING FROM QUESTION RESPONSE DATASET
# Standardize correct answer indicator
df_quiz_prep <- mutate(df_question_response_master,
                       is_correct = case_when(correct == "true" ~ TRUE, 
                                              correct == "True" ~ TRUE,
                                              correct == TRUE ~ TRUE,
                                              TRUE ~ FALSE))

# Grouping
df_quiz_grouped <- group_by(df_quiz_prep, learner_id, course_id)

# Calculate quiz pass rate (mean of correct answers)
df_quiz_metrics <- summarise(df_quiz_grouped,
                             quiz_pass_rate = mean(is_correct, na.rm = TRUE),
                             .groups = "drop")

# 4.4 COMBINE ALL METRICS INTO FINAL DATAFRAME
# Join Enrolments with Activity Metrics
df_merged_step1 <- left_join(df_enrolments_clean, 
                             df_activity_metrics, 
                             by = c("learner_id", "course_id"))

# Join with Quiz Metrics
df_final_raw <- left_join(df_merged_step1, 
                          df_quiz_metrics, 
                          by = c("learner_id", "course_id"))

# Final NA Handling for Metrics
df_final <- mutate(df_final_raw,
                   total_steps_completed = replace_na(total_steps_completed, 0),
                   week1_steps = replace_na(week1_steps, 0))

#-------------------------------------------------------------------------------

# 5. FINAL CLEAN UP
rm(list = c("all_enrolments", 
            "all_step_activity", 
            "all_question_response", 
            "course_ids", 
            "course_id", 
            "enrolments",
            "step_activity",
            "question_response",
            "var_enrolments", 
            "var_step_activity", 
            "var_question_response",
            "df_enrolments_selected",
            "df_enrolments_clean",
            "df_activity_filtered",
            "df_activity_grouped",
            "df_activity_metrics",
            "df_quiz_prep",
            "df_quiz_grouped",
            "df_quiz_metrics",
            "df_merged_step1",
            "df_final_raw")
   )

rm(list = ls(pattern = "cyber.security.*"))

#-------------------------------------------------------------------------------

# 6. CACHE DATAFRAMES
cache("df_enrolments_master")
cache("df_step_activity_master")
cache("df_question_response_master")
cache("df_final")