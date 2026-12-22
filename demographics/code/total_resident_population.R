# Demographics: Total resident population, 2025 #

# Source: Mid-year estimates 2025. Ward-level population estimates (official statistics in development
# URL: https://www.nomisweb.co.uk
# Licence: Open Government Licence

library(tidyverse)


df <- read_csv("https://www.nomisweb.co.uk/api/v01/dataset/NM_2014_1.data.csv?geography=767563058...767563078&date=latest&gender=0&c_age=200&measures=20100") %>%
  select(area_code = GEOGRAPHY_CODE, area_name = GEOGRAPHY_NAME, date = DATE_CODE, value = OBS_VALUE) %>%
  mutate(area_name = gsub(" \\(Trafford\\)", "", area_name)) %>%
  mutate(period = paste0(date,"-06-30"), indicator= "Total resident population", measure = "Count", unit = "Persons") %>%
  select(area_code, area_name, indicator, period, measure, unit, value)

write_csv(df, "../data/total_resident_population.csv")
