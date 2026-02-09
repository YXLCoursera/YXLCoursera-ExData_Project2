NEI <- readRDS("summarySCC_PM25.rds")

totals_us <- aggregate(Emissions ~ year, data = NEI, sum, na.rm = TRUE)

png("plot1.png", width = 480, height = 480)
plot(
  totals_us$year, totals_us$Emissions,
  type = "b", pch = 19,
  xlab = "Year",
  ylab = "Total PM2.5 Emissions (tons)",
  main = "Total PM2.5 Emissions in the United States"
)
dev.off()
