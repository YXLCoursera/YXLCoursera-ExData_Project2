NEI <- readRDS("summarySCC_PM25.rds")

NEI$type_upper <- toupper(as.character(NEI$type))
balt_onroad <- NEI[NEI$fips == "24510" & NEI$type_upper == "ON-ROAD", ]

balt_onroad_year <- aggregate(Emissions ~ year, data = balt_onroad, sum, na.rm = TRUE)

library(ggplot2)

png("plot5.png", width = 720, height = 480)
ggplot(balt_onroad_year, aes(x = year, y = Emissions)) +
  geom_line() +
  geom_point() +
  labs(
    title = "Baltimore PM2.5 Emissions from Motor Vehicles (ON-ROAD)",
    x = "Year",
    y = "Total PM2.5 Emissions (tons)"
  )
dev.off()
