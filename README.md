# Penguenlerde Gaga Ölçüleri: Tür Bilgisi Göz Ardı Edilince İlişki Tersine Dönüyor

**MBG4181 Biyolojik Veri Analizi ve Görüntüleme · Poster Ödevi**

Ayşenur Solmaz (25023659)

![Poster önizlemesi](poster_onizleme.png)

> Posterin son hali: [`poster.pdf`](poster.pdf) (A0, dikey, tek sayfa)

---

## Ders hakkında

**MBG4181 Biyolojik Veri Analizi ve Görüntüleme**, Yıldız Teknik Üniversitesi Moleküler Biyoloji ve Genetik Bölümü'nde 2026 Güz döneminde **Alper Yılmaz** tarafından verilen bir derstir. Dersin amacı, biyolojik verilerle çalışmak için gereken temel veri bilimi becerilerini R üzerinden kazandırmaktır. Veri; içe aktarılır, düzenlenir, dönüştürülür, görselleştirilir, modellenir ve sonuçlar tekrarlanabilir belgelerle paylaşılır.

Ders notları: <https://alperyilmaz.github.io/mbg4181/>

### Dersin işlediği konular

| Hafta | Konu |
|---|---|
| 1 | `tidyverse`'e genel bakış |
| 2 | `select()`, `filter()` ile veri seçme ve süzme |
| 3 | `mutate()`, `summarise()` ile yeni değişkenler ve özetler |
| 4 | Dosyalardan veri okuma |
| 5 | `pivot_longer()` / `pivot_wider()` ve tablo birleştirme (`join`) |
| 6 | `ggplot2` ile veri görselleştirme |
| 7 | Metin ve ağ analizi (`tidytext`, `tidygraph`) |
| 8–9 | Quarto / R Markdown ile rapor, web sitesi, sunum ve **poster** üretimi |
| 10 | GEO/SRA'dan RNA-seq verisi, `DESeq2` ile diferansiyel ifade analizi, volcano plot ve PCA |
| 11–12 | Seçilen veri ile ödev hazırlama ve değerlendirme |

Dersin temel kaynağı *R for Data Science* (2. baskı, Wickham, Çetinkaya-Rundel ve Grolemund, 2023) kitabıdır.

### Poster ödevi

Derste poster, Quarto ile **raporla aynı `.qmd` mantığıyla** üretilir: A0 dikey sayfa, 3 sütun, üstte başlık, altta kaynakça. Poster bir rapor değil, **tek bir ana mesajı** olan bir özettir. Şablon olarak [`bbucior/docposter`](https://github.com/bbucior/docposter) Quarto eklentisi kullanılır.

Değerlendirme ölçütleri (her biri 2 puan):

- [x] Taslak figür: [`taslak_figur.R`](taslak_figur.R) → [`taslak_figur.png`](taslak_figur.png)
- [x] Poster `qmd` dosyası: [`poster.qmd`](poster.qmd)
- [x] `qmd` dosyasının başarıyla PDF'e dönüşmesi: [`poster.pdf`](poster.pdf)
- [x] Posterde en az 3 figür: 4 figür ve 1 tablo
- [x] Mantıklı bir akış: Giriş → Araştırma sorusu → Veri ve yöntem → Bulgular → Sonuç → Kaynaklar

---

## Posterin konusu

**Araştırma sorusu:** Penguenlerde gaga uzunluğu arttıkça gaga derinliği artar mı, azalır mı? Cevap, türü hesaba katıp katmamamıza bağlı mı?

**Veri:** Antarktika'daki Palmer Takımadaları'nda ölçülen Adelie, Chinstrap ve Gentoo penguenleri ([`palmerpenguins`](https://allisonhorst.github.io/palmerpenguins/), Palmer Station LTER). Ham veri [`data/penguenler.csv`](data/penguenler.csv) dosyasındadır (344 birey) ve analizde `read_csv()` ile okunur. Eksik ölçümler çıkarıldıktan sonra 333 birey kalır.

**Ana bulgu (Simpson paradoksu):** Tüm penguenler birlikte incelendiğinde gaga uzunluğu ile derinliği arasındaki korelasyon **negatiftir** (r = −0,23). Veri türlere ayrıldığında ise **her türün kendi içinde ilişki pozitiftir** (r = 0,39–0,65). Genel negatif eğilimi oluşturan şey türler arasındaki büyüklük farkıdır: Gentoo hem en ağır tür hem de en sığ gagaya sahiptir.

### Koddan çıkan sonuçlar

`poster.qmd` render edildiğinde veriden hesaplanan değerler (n = 333):

| Tür | Birey sayısı | Korelasyon (r) | Ort. gaga uzunluğu (mm) | Ort. gaga derinliği (mm) | Ort. vücut ağırlığı (kg) |
|---|---:|---:|---:|---:|---:|
| Adelie | 146 | 0,39 | 38,8 | 18,3 | 3,71 |
| Chinstrap | 68 | 0,65 | 48,8 | 18,4 | 3,73 |
| Gentoo | 119 | 0,65 | 47,6 | 15,0 | 5,09 |
| **Tümü** | **333** | **−0,23** | | | |

Adalara göre örneklem (Şekil 1): Biscoe'da 44 Adelie ve 119 Gentoo, Dream'de 55 Adelie ve 68 Chinstrap, Torgersen'de 47 Adelie.

Tür ve cinsiyete göre ortalama vücut ağırlığı (Şekil 4, kg):

| Tür | Dişi | Erkek |
|---|---:|---:|
| Adelie | 3,37 | 4,04 |
| Chinstrap | 3,53 | 3,94 |
| Gentoo | 4,68 | 5,48 |

| Şekil | İçerik |
|---|---|
| Şekil 1 | Örneklem yapısı: her adada hangi türden kaç birey var |
| Şekil 2 | Tüm veride gaga uzunluğu–derinliği (negatif eğilim) |
| Şekil 3 | Aynı ilişki türlere göre renklendirilmiş (her türde pozitif eğilim) |
| Şekil 4 | Tür ve cinsiyete göre vücut ağırlığı |
| Tablo 1 | Tür bazında Pearson korelasyon katsayıları |

Metindeki tüm sayılar elle yazılmamıştır; render sırasında R ile veriden hesaplanır.

### Taslaktan son hale

[`taslak_figur.R`](taslak_figur.R) posterin ana figürünün ilk halidir: gaga ölçüleri eksik olmayan 342 penguen tek renk ve tek regresyon çizgisiyle çizilmiştir, bu yüzden ilişki negatif görünür (r = −0,24). Son halde (Şekil 3) noktalar türe göre renklendirilmiş ve her tür için ayrı bir çizgi eklenmiştir. Böylece ilişkinin tür içinde pozitif olduğu ortaya çıkmıştır.

---

## Klasör yapısı

```
.
├── data/
│   ├── penguenler.csv    # Ham veri (344 penguen), read_csv() ile okunur
│   └── veri_hazirla.R    # CSV'nin palmerpenguins paketinden nasıl üretildiği
├── poster.qmd            # Posterin kaynak dosyası (metin + R kodu)
├── poster-stil.html      # Şablona ek CSS stilleri (yerleşim)
├── poppins.css           # Poppins yazı tipi ve lacivert (#000080) renk teması
├── fonts/                # Poppins yazı tipi dosyaları (OFL lisansı)
├── poster.pdf            # Render edilmiş poster (A0)
├── poster_onizleme.png   # README için posterin küçük görüntüsü
├── taslak_figur.R        # Taslak figürü çizen betik
├── taslak_figur.png      # Taslak figür
├── _quarto.yml           # Quarto proje ayarları (PDF'e çevirme adımı dahil)
├── _extensions/          # bbucior/docposter şablonu
└── Resources/            # Kaynakça biçimi (ACS CSL)
```

## Nasıl çalıştırılır

Gerekenler: [R](https://cran.r-project.org/), [Quarto](https://quarto.org/) (RStudio ile birlikte gelir) ve PDF çıktısı için Google Chrome.

1. Paketleri bir kez kurun (R Console):

   ```r
   install.packages(c("tidyverse", "processx", "rmarkdown", "ragg", "systemfonts"))
   ```

2. Taslak figürü üretin:

   ```r
   source("taslak_figur.R")
   ```

3. Posteri render edin (RStudio'da `poster.qmd` → **Render** ya da terminalde):

   ```bash
   quarto render poster.qmd
   ```

   `poster.html` oluşur; ardından `_quarto.yml` içindeki `post-render` adımı Chrome ile `poster.pdf` dosyasını üretir.

**Chrome yoksa** (ör. Posit Cloud): `_quarto.yml` içinde `post-render` altındaki satırın başına `#` koyun, tekrar render edin, `poster.html` dosyasını Chrome'da açın ve **Yazdır → PDF olarak kaydet** (kenar boşlukları: Yok, arka plan grafikleri: açık) yolunu izleyin.

---

## Kaynaklar

- Horst, A. M.; Hill, A. P.; Gorman, K. B. *palmerpenguins: Palmer Archipelago (Antarctica) penguin data*, 2020.
- Gorman, K. B.; Williams, T. D.; Fraser, W. R. Ecological sexual dimorphism and environmental variability within a community of Antarctic penguins (genus *Pygoscelis*). *PLoS ONE* **2014**, 9 (3), e90081.
- Wickham, H.; Çetinkaya-Rundel, M.; Grolemund, G. *R for Data Science* (2nd ed.); O'Reilly, 2023.
- Yazı tipi: [Poppins](https://fonts.google.com/specimen/Poppins) (SIL Open Font License, `fonts/OFL.txt`).
- Poster şablonu: [bbucior/docposter](https://github.com/bbucior/docposter) (Benjamin Bucior). Şablon dosyaları kendi lisanslarıyla `_extensions/bbucior/docposter/` altında yer alır.
