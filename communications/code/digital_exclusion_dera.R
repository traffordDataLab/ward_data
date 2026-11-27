## National Digital Exclusion Index DERA##

# Source: NHS England
# URL: https://www.england.nhs.uk/about/equality/equality-hub/national-healthcare-inequalities-improvement-programme/the-digital-exclusion-risk-atlas/
# Licence:
#Method: Best fit LSOA to Ward population weighted score

library(tidyverse) ; library(jsonlite) ; library(sf)

# LSOA (2021) to Electoral Ward (2026) to LAD (2026) Best Fit Lookup in EW ##
# Source: ONS Open Geography Portal
# Publisher URL: https://geoportal.statistics.gov.uk/datasets/b199ce19005d41538b864259b05d19f5/about
# Licence: Open Government Licence 3.0

lookup <- st_read("https://services1.arcgis.com/ESMARspQHYMw9BZ9/arcgis/rest/services/LSOA21_WD26_LAD26_EW_LU/FeatureServer/0/query?where=LAD26NM%20%3D%20'TRAFFORD'&outFields=LSOA21CD,LSOA21NM,WD26CD,WD26NM,LAD26CD,LAD26NM&outSR=4326&f=json") 

#Export Data from https://experience.arcgis.com/experience/e990bec3d90f4a0dbb15e56dd58da5e7/page/Home for the local authority for all deciles and save it locally

raw <- read_csv("GI3904_DERA_Data_-1072918754886891936.csv")

# Mid-2024 population estimates
# Source: Nomis / ONS
# URL: https://www.nomisweb.co.uk/datasets/pestsyoala
# Licence: Open Government Licence 3.0

lsoa_population <- read_csv(paste0("https://www.nomisweb.co.uk/api/v01/dataset/NM_2014_1.data.csv?geography=",paste(c(lookup$LSOA21CD), collapse = ','),"&date=latest&gender=0&c_age=200&measures=20100")) %>%
  select(LSOA21CD = GEOGRAPHY_CODE, pop = OBS_VALUE)


df <- raw %>%
  left_join(lookup, by = "LSOA21CD") %>%
  left_join(lsoa_population,  by = "LSOA21CD") %>%
  select(area_name = WD26NM, area_code = WD26CD, DERA_SCORE, pop) %>%
  group_by(area_name, area_code) %>%
  summarise(DERA_SCORE_ward = round(sum(DERA_SCORE*pop)/sum(pop), 1)) %>%
  mutate(period = "2026",
         indicator = "Digital Exclusion Index from DERA",
         measure = "Weighted Score",
         unit = "Score") %>%
  select(area_code, area_name, indicator, period, measure, unit, value = DERA_SCORE_ward)

write_csv(df, "../data/digital_exclusion_dera.csv")
