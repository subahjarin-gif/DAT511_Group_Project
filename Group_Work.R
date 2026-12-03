# Group Project: Data Cleaning and Tidy Data Preparation
# Dataset: Human Activity Recognition Using Smartphones




data_dir <- "UCI HAR Dataset"

# TASK 1:
features <- read.table(
  file.path(data_dir, "features.txt"),
  col.names = c("index", "feature"),
  stringsAsFactors = FALSE
)

activity_labels <- read.table(
  file.path(data_dir, "activity_labels.txt"),
  col.names = c("code", "label"),
  stringsAsFactors = FALSE
)

x_train <- read.table(
  file.path(data_dir, "train", "X_train.txt"),
  colClasses = "numeric"
)

y_train <- read.table(
  file.path(data_dir, "train", "y_train.txt"),
  col.names = "activity",
  colClasses = "integer"
)

subject_train <- read.table(
  file.path(data_dir, "train", "subject_train.txt"),
  col.names = "subject",
  colClasses = "integer"
)

x_test <- read.table(
  file.path(data_dir, "test", "X_test.txt"),
  colClasses = "numeric"
)

y_test <- read.table(
  file.path(data_dir, "test", "y_test.txt"),
  col.names = "activity",
  colClasses = "integer"
)

subject_test <- read.table(
  file.path(data_dir, "test", "subject_test.txt"),
  col.names = "subject",
  colClasses = "integer"
)

measurements <- rbind(x_train, x_test)
subjects <- rbind(subject_train, subject_test)
activities <- rbind(y_train, y_test)

merged_data <- cbind(subjects, activities, measurements)



# TASK 2: EXTRACT MEAN AND STANDARD DEVIATION MEASUREMENTS
selected <- grep(
  "-(mean|std)\\(\\)$|-(mean|std)\\(\\)-[XYZ]$",
  features$feature
)


clean_data <- merged_data[, c(1, 2, selected + 2)]
head(clean_data)


# TASK 3:
print(activity_labels)

clean_data$activity <- activity_labels$label[
  match(clean_data$activity, activity_labels$code)
]

table(clean_data$activity)


# TASK 4:
variable_names <- features$feature[selected]
variable_names <- gsub("BodyBody", "Body", variable_names, fixed = TRUE)
variable_names <- sub("^t", "time", variable_names)
variable_names <- sub("^f", "frequency", variable_names)
variable_names <- gsub("Acc", "Acceleration", variable_names, fixed = TRUE)
variable_names <- gsub("Gyro", "Gyroscope", variable_names, fixed = TRUE)
variable_names <- gsub("Mag", "Magnitude", variable_names, fixed = TRUE)
variable_names <- gsub("mean()", "Mean", variable_names, fixed = TRUE)
variable_names <- gsub("std()", "StandardDeviation", variable_names, fixed = TRUE)
variable_names <- gsub("-", "", variable_names, fixed = TRUE)
names(clean_data) <- c("subject", "activity", variable_names)

str(clean_data)


head(clean_data[, 1:6])


# TASK 5:
tidy_data <- aggregate(
  clean_data[, variable_names],
  by = list(
    subject = clean_data$subject,
    activity = clean_data$activity
  ),
  FUN = mean
)

tidy_data <- tidy_data[
  order(tidy_data$subject, tidy_data$activity),
]

rownames(tidy_data) <- NULL

dim(tidy_data)
head(tidy_data[, 1:6])

write.table(
  tidy_data,
  "TidyData.csv",
  row.names = FALSE
)
