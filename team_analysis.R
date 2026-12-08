# Contributors
# Wrangling: Aarush Narang
# Summary: Manasvi Reddy Potla
# Plot: Dominick Ferreira
# Checks: Kayla Smith
# Documentation: Yeji Jeon

library(tidyverse)
gtd <- read_csv("data/gtd_sample.csv")

# ---- Role 1: Wrangling ----

gtd_clean <- gtd %>%
  filter(!is.na(iyear)) %>%
  select(iyear, region_txt, country_txt, attacktype1_txt, nkill, success) %>%
  mutate(decade = paste0(floor(iyear / 10) * 10, "s"))

# ---- Role 2: Summary ----

# Compare the number of attacks, fatalities, and success rates
# across regions and decades.
gtd_summary <- gtd_clean %>%
  group_by(region_txt, decade) %>%
  summarise(
    n_attacks = n(),
    total_killed = sum(nkill, na.rm = TRUE),
    success_rate = mean(success == 1, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(region_txt, decade)


# ---- Role 3: Plot ----
attacks_plot <- ggplot(gtd_summary,
                       aes(x = decade, y = n_attacks,
                           group = region_txt, colour = region_txt)) + 
  geom_line() +                                                        
  labs(x = "Year (Decade)", y = "Attacks (number)", colour = "Regions")+
  theme_light()
  
attacks_plot # renders the plot

# ---- Role 4: Checks ----
# Done by Kayla
