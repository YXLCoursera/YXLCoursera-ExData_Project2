NEI <- readRDS("summarySCC_PM25.rds")

balt <- subset(NEI, fips == "24510")
totals_balt <- aggregate(Emissions ~ year, data = balt, sum, na.rm = TRUE)

png("plot2.png", width = 480, height = 480)
plot(
  totals_balt$year, totals_balt$Emissions,
  type = "b", pch = 19,
  xlab = "Year",
  ylab = "Total PM2.5 Emissions (tons)",
  main = "Total PM2.5 Emissions in Baltimore City, MD"
)
dev.off()
