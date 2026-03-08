## Compare emissions from motor vehicle sources in Baltimore City with emissions 
## from motor vehicle sources in Los Angeles County, California 
## (fips == "06037", fips == "06037"start color red, start verbatim, 
## fips == "06037", end verbatim, end color red). 
## Which city has seen greater changes over time in motor vehicle emissions?

## Install Packages
install.packages("dplyr")
install.packages("ggplot2")
install.packages("stringr")

library(dplyr)
library(ggplot2)
library(stringr)

## Create NEI Variable to read "summarySCC_PM25.rds" file
NEI <- readRDS("summarySCC_PM25.rds")

## Create SCC Variable to read "Source_Classification_Code.rds" file
SCC <- readRDS("Source_Classification_Code.rds")

vehicleSCC <- filter(SCC, str_detect(SCC.Level.Two, "[Vv]ehicle"))
vehicleNEI <- filter(NEI, SCC %in% vehicleSCC$SCC)

balt_la <- vehicleNEI %>% filter(fips %in% c("24510", "06037"))

facet_labels <- as_labeller(c(`24510` = "Baltimore City", `06037` = "Los Angeles County"))

g6 <- ggplot(balt_la, aes(factor(year), Emissions), fill = fips)
g6 + geom_bar(stat = "identity") +
    theme_bw(base_family = "Helvetica") +
    facet_grid(. ~ fips, labeller = facet_labels) +
    labs(x = "Years", y = "Total emissions", 
         title = "Motor Vehicle Emissions between Baltimore & LA County from 1999 to 2008") +
    ggsave("plot6.png", width = 30, height = 30, units = "cm")

