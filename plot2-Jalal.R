## Have total emissions from PM2.5 decreased in the Baltimore City, Maryland (
##  fips == "24510"  fips == "24510"start color red, start verbatim, 
## fips == "24510", end verbatim, end color red) from 1999 to 2008? 
## Use the base plotting system to make a plot answering this question.

## install "dplyr" package
install.packages("dplyr")

library(dplyr)

getwd()

## Create NEI Variable to read "summarySCC_PM25.rds" file
NEI <- readRDS("summarySCC_PM25.rds")

balt <- NEI %>% select(fips, Emissions, year) %>%
    filter(fips == '24510') %>%
    group_by(year) %>%
    mutate(year = factor(year)) %>%
    summarize(total_em = sum(Emissions))

## Create the Plot File
png(filename = "plot2.png")

with(
    balt,
    barplot(
        total_em,
        names = year,
        xlab = "Years",
        ylab = "Emissions",
        main = "Total Emissions in Baltimore City from 1999 to 2008"
    )
)

dev.off()
