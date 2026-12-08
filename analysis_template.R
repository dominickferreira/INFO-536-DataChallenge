# Contributors
# Wrangling:
# Summary:

# Plot:

# Checks:

# Documentation:

library(tidyverse)
gtd <- read_csv("data/gtd_sample.csv")

# ---- Role 1: Wrangling ----

# ---- Role 2: Summary ----

# ---- Role 3: Plot ----
attacks_plot <- ggplot(gtd_summary,
                       aes(x = decade, y = n_attacks,
                           group = region_txt, colour = region_txt)) + 
  geom_line() +                                                        
  labs(x = "Year (Decade)", y = "Attacks (number)", colour = "Regions")+
  theme_light() 
  
attacks_plot #renders the plot

# ---- Role 4: Checks ----
