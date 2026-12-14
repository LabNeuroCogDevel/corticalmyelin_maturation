# A script to recode lunaids into NCOMM ids for publicly released data derivatives
library(dplyr)
library(openxlsx)

demos.R1.data <- readxl::read_xlsx("/Volumes/Hera/Projects/corticalmyelin_development/code/corticalmyelin_maturation/source_data/developmentalsample_demographics_R1.xlsx")

id_key <- demos.R1.data %>% distinct(subject_id) %>%
          mutate(subject_id_ncomm = paste0("sub-", 1:n()))

demos.R1.data <- left_join(demos.R1.data, id_key, by = "subject_id", relationship = "many-to-one")
demos.R1.data <- demos.R1.data %>% select(subject_id, subject_id_ncomm, session_id, age, sex, cortical.compartment, everything())

demos.R1.data <- demos.R1.data %>% select(-subject_id)

write.csv(id_key, "/Volumes/Hera/Projects/corticalmyelin_development/code/corticalmyelin_maturation/source_data/lunaid_ncommid_key.csv", row.names = F, quote = F)
write.xlsx(demos.R1.data, file = "/Volumes/Hera/Projects/corticalmyelin_development/code/corticalmyelin_maturation/source_data/developmentalsample_demographics_R1.xlsx")