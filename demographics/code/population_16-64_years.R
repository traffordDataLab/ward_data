# Demographics: Percentage of population aged 16-64 years, 2025 #

# Source: Mid-year estimates 2025. Ward-level population estimates (official statistics in development
# URL: https://www.nomisweb.co.uk
# Licence: Open Government Licence

library(tidyverse)


df <- read_csv("https://www.nomisweb.co.uk/api/v01/dataset/NM_2014_1.data.csv?geography=767563058...767563078&date=latest&gender=0&c_age=200,203&measures=20100") %>%
  select(area_code = GEOGRAPHY_CODE, area_name = GEOGRAPHY_NAME, date = DATE_CODE, value = OBS_VALUE, age = C_AGE_NAME) %>%
  mutate(area_name = gsub(" \\(Trafford\\)", "", area_name)) %>%
  pivot_wider(names_from = "age", values_from = "value") %>%
  mutate(Percentage = round(`Aged 16 to 64`/`All Ages`*100,1)) %>%

  rename(Count= `Aged 16 to 64`) %>%
  select(-`All Ages`) %>%
  pivot_longer(c(Percentage,Count), names_to = "measure", values_to = "value") %>%
  mutate(measure = factor(measure, levels = c("Percentage", "Count"))) %>%
  arrange(measure) %>%
  mutate(period = paste0(date,"-06-30"), indicator= "Population aged 16-64 years", unit = "Persons") %>%
  select(area_code, area_name, indicator, period, measure, unit, value)


write_csv(df, "../data/population_16-64_years.csv")  
