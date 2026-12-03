# Data Cleaning and Tidy Data Preparation

This project cleans the [UCI Human Activity Recognition dataset](https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones).

## Files

- `GroupWork.R`: Merges and cleans the data, selects mean and standard deviation measurements, and calculates averages by subject and activity.
- `TidyData.csv`: Final tidy dataset (180 rows and 68 columns).
- `CodeBook.md`: Variable descriptions, summaries and cleaning steps.

## How to run

Download and place the original dataset ZIP (`getdata_projectfiles_UCI HAR Dataset.zip`) extracted `UCI HAR Dataset` folder in the project directory. Set this as your R working directory and run:

```r
source("GroupWork.R")
```

This generates `TidyData.txt`. No additional R packages are required.
