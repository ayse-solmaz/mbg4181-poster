# Veriyi hazırlama: palmerpenguins paketindeki ham ölçümleri CSV olarak kaydeder.
# Bu betik yalnızca bir kez çalıştırılır; poster ve taslak figür veriyi
# data/penguenler.csv dosyasından read_csv() ile okur.
#
# Kaynak: Horst, Hill ve Gorman (2020), palmerpenguins R paketi;
# veriyi toplayanlar: Gorman, Williams ve Fraser (2014), Palmer Station LTER.

library(readr)
library(palmerpenguins)

write_csv(penguins, "data/penguenler.csv")
