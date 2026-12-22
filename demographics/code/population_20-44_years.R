# Demographics: Percentage of population aged 20-44 years, 2025 #

# Source: Mid-year estimates 2022. Ward-level population estimates (official statistics in development
# URL: https://www.nomisweb.co.uk
# Licence: Open Government Licence

library(tidyverse)


df <- read_csv("https://www.nomisweb.co.uk/api/v01/dataset/NM_2014_1.data.csv?geography=767563058...767563078&date=latest&gender=0&c_age=200,6...10&measures=20100") %>%
  select(area_code = GEOGRAPHY_CODE, area_name = GEOGRAPHY_NAME, date = DATE_CODE, value = OBS_VALUE, age = C_AGE_NAME) %>%
  mutate(area_name = gsub(" \\(Trafford\\)", "", area_name)) %>%
  mutate(age = ifelse(age == "All Ages","All Ages","Aged 20 to 44")) %>%
  group_by(area_code,area_name,date,age) %>%
  summarise(value = sum(value)) %>%
  ungroup() %>%
  pivot_wider(names_from = "age", values_from = "value") %>%
  mutate(Percentage = round(`Aged 20 to 44`/`All Ages`*100,1)) %>%
  rename(Count= `Aged 20 to 44`) %>%
  select(-`All Ages`) %>%
  pivot_longer(c(Percentage,Count), names_to = "measure", values_to = "value") %>%
  mutate(measure = factor(measure, levels = c("Percentage", "Count"))) %>%
  arrange(measure) %>%
  mutate(period = paste0(date,"-06-30"), indicator= "Population aged 80 or more years", unit = "Persons") %>%
  select(area_code, area_name, indicator, period, measure, unit, value)


write_csv(df, "../data/population_20-44_years.csv")
