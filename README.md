# Synthea Hospital: Shiny dashboard

Yekun layihənin interaktiv hissəsi.

🖥️ **Canlı versiya:** [ulker111.shinyapps.io/synthea-hospital](https://ulker111.shinyapps.io/synthea-hospital/)

## Necə işə salmaq

1. RStudio-da `app.R` faylını açın.
2. Yuxarıdakı **Run App** düyməsini sıxın.

Tətbiq hesabatdan (`analysis.Rmd`) yaradılmış kiçik cədvəlləri (`kartlar.rds`, `tab_olum.rds`, `risk.rds` və s.) oxuyur. Kursun datası paylaşılmadığı üçün bu fayllar repo-da yoxdur, onlar `app.R` ilə eyni qovluqda olmalıdır.

Lazım olan paketlər: `shiny`, `shinythemes`, `DT`, `data.table`, `ggplot2`.

## Bölmələr

| Bölmə | Nə göstərir |
|---|---|
| Ümumi baxış | Pasiyent, müraciət və ölüm sayı, müşahidə dövrü |
| Deskriptiv | Yaş-cins quruluşu, yaşa görə ölüm payı, xəstəliklərin yaşa görə payı, ölüm səbəbləri (filtrlərlə) |
| Anomaliyalar | 4 anomaliya ayrı düymələrdə: "gözlənilən" və "datada gördüyümüz" müqayisəsi, qrafik, IQR outlier cədvəli |
| Fərziyyələr | 5 fərziyyə: nəticə, test, p-dəyəri və qrafik |
| Proqnoz | Aylıq dəyişmə, 2017-ci ilin qalan ayları üçün proqnoz və 95% aralıq |
| Risk | Yaş, cins və təzyiqə görə ürək-damar ölüm riski: yaşı yazmaq, nəticəni sadə cümlə ilə görmək |

Bütün cədvəllərdə axtarış və **Copy, CSV, Excel, Print** düymələri var. Tətbiq telefonda da işləyir.
