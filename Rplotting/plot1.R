install.packages("data.table")
library(data.table)

# step1
file_path <- "~/Desktop/class4unit1/household_power_consumption.txt" 

date_col <- fread(file_path, select = c("Date"), na.strings = "?")

target_dates <- c("1/2/2007", "2/2/2007")

start_row <- which(date_col$Date == target_dates[1])[1]

end_row <- which(date_col$Date == target_dates[2])[length(which(date_col$Date == target_dates[2]))]

n_rows <- end_row - start_row + 1

# step2
power_data <- fread(file_path, skip = start_row, nrows = n_rows,
              na.strings = "?", header = FALSE)

col_names <- colnames(fread(file_path, nrows = 0))
setnames(power_data, col_names)

power_data$DateTime <- as.POSIXct(paste(power_data$Date, power_data$Time),
                            format = "%d/%m/%Y %H:%M:%S")

power_data <- power_data[complete.cases(power_data), ]

# plot1.R
png("plot1.png", width = 480, height = 480, bg = "transparent")
hist(power_data$Global_active_power, col = "red", main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)", ylab = "Frequency")
dev.off()