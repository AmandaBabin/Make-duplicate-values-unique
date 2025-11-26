library(tidyverse)

listIDs <- read.csv(r"(U:\OBIS\2024 update\listIDs.csv)")

addIDs <- tibble(ID = listIDs$ID) %>%
  group_by(ID) %>% 
  mutate(ID = case_when(
    n() == 1 ~ ID,
    n() > 1 ~ paste0(ID, "_", row_number())
  )) %>%
  ungroup()

write_csv(addIDs,"added_IDs.csv")