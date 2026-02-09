NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

coal_comb_scc <- subset(
  SCC,
  grepl("coal", EI.Sector, ignore.case = TRUE) &
    grepl("comb", EI.Sector, ignore.case = TRUE)
)

coal_nei <- merge(NEI, coal_comb_scc, by = "SCC")
coal_us <- aggregate(Emissions ~ year, data = coal_nei, sum, na.rm = TRUE)

library(ggplot2)

png("plot4.png", width = 720, height = 480)
ggplot(coal_us, aes(x = year, y = Emissions)) +
  geom_line() +
  geom_point() +
  labs(
    title = "US PM2.5 Emissions from Coal Combustion-Related Sources",
    x = "Year",
    y = "Total PM2.5 Emissions (tons)"
  )
dev.off()
