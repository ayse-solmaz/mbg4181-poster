# Taslak figür: posterin ana figürünün ilk hali
# Çalıştırınca klasöre taslak_figur.png kaydedilir.

library(tidyverse)

# Veriyi data/ klasöründen oku
penguenler <- read_csv("data/penguenler.csv", show_col_types = FALSE)

peng <- penguenler |>
  drop_na(bill_length_mm, bill_depth_mm)

# İlk deneme: tüm penguenler tek renk, tek regresyon çizgisi
taslak <- ggplot(peng, aes(x = bill_length_mm, y = bill_depth_mm)) +
  geom_point() +
  geom_smooth(method = "lm") +
  labs(
    title = "Taslak: Gaga uzunluğu ve gaga derinliği",
    x = "Gaga uzunluğu (mm)",
    y = "Gaga derinliği (mm)"
  )

# RStudio'da çalıştırınca grafiği ekranda da göster
if (interactive()) print(taslak)

ggsave("taslak_figur.png", taslak, width = 7, height = 5, dpi = 200)

# Not: Taslakta ilişki negatif görünüyor. Posterdeki son halde noktalar türe
# göre renklendirildi ve her tür için ayrı çizgi çizildi; ilişkinin tür
# içinde pozitif olduğu ortaya çıktı (Simpson paradoksu).
