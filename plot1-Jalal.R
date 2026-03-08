## Have total emissions from PM2.5 decreased in the United States 
## from 1999 to 2008? Using the base plotting system, make a plot showing 
## the total PM2.5 emission from all sources for each 
## of the years 1999, 2002, 2005, and 2008.


## install "dplyr" package
install.packages("dplyr")
library(dplyr)

getwd()

## Create NEI Variable to read "summarySCC_PM25.rds" file
NEI <- readRDS("summarySCC_PM25.rds")

# data tidying for plot
total <- NEI %>% select(Emissions, year) %>%
    group_by(year) %>%
    mutate(year = factor(year)) %>%
    summarize(total_em = sum(Emissions))

## Create the Plot File
png(filename = "plot1.png")

# create bar plot with base R
with(
    total,
    barplot(
        total_em,
        names = year,
        xlab = "Years",
        ylab = "Emissions",
        main = "Emissions over the years"
    )
)

dev.off()
