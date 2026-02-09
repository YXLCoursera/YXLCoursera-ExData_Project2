## plot6.R
## Compare motor vehicle (ON-ROAD) PM2.5 emissions:
## Baltimore City, MD vs Los Angeles County, CA (1999-2008)

NEI <- readRDS("summarySCC_PM25.rds")

NEI$type_upper <- toupper(as.character(NEI$type))
target <- NEI[
  NEI$fips %in% c("24510", "06037") & NEI$type_upper == "ON-ROAD",
]

target$Location <- ifelse(
  target$fips == "24510",
  "Baltimore City, MD",
  "Los Angeles County, CA"
)

comp <- aggregate(Emissions ~ year + Location, data = target, sum, na.rm = TRUE)

library(ggplot2)

png("plot6.png", width = 720, height = 480)
ggplot(comp, aes(x = year, y = Emissions, group = Location, linetype = Location)) +
  geom_line() +
  geom_point() +
  labs(
    title = "Motor Vehicle (ON-ROAD) PM2.5 Emissions: Baltimore vs Los Angeles County",
    x = "Year",
    y = "Total PM2.5 Emissions (tons)",
    linetype = "Location"
  )
dev.off()
