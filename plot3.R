NEI <- readRDS("summarySCC_PM25.rds")

balt <- subset(NEI, fips == "24510")
balt_by_type <- aggregate(Emissions ~ year + type, data = balt, sum, na.rm = TRUE)

library(ggplot2)

png("plot3.png", width = 720, height = 480)
ggplot(balt_by_type, aes(x = factor(year), y = Emissions)) +
  geom_col() +
  facet_wrap(~ type, nrow = 2, scales = "free_y") +
  labs(
    title = "Baltimore PM2.5 Emissions by Source Type",
    x = "Year",
    y = "Total PM2.5 Emissions (tons)"
  )
dev.off()
