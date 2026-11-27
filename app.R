library(shiny)
library(shinythemes)
library(DT)
library(data.table)
library(ggplot2)

# Rmd-de hazirladigimiz cedveller (yekun_layihe_app qovlugunda)
kartlar          = readRDS("kartlar.rds")
tab_yas_cins     = readRDS("tab_yas_cins.rds")
tab_olum_payi    = readRDS("tab_olum_payi.rds")
tab_olum         = readRDS("tab_olum.rds")
tab_xestelik     = readRDS("tab_xestelik.rds")
tab_iqr          = readRDS("tab_iqr.rds")
tab_sinir        = readRDS("tab_sinir.rds")
tab_usaq_tezyiq  = readRDS("tab_usaq_tezyiq.rds")
tab_boyuk_tezyiq = readRDS("tab_boyuk_tezyiq.rds")
tenef_orta       = readRDS("tenef_orta.rds")
ferziyyeler      = readRDS("ferziyyeler.rds")
tab_f1           = readRDS("tab_f1.rds")
tab_f3           = readRDS("tab_f3.rds")
tab_f4           = readRDS("tab_f4.rds")
tab_f5           = readRDS("tab_f5.rds")
ayliq            = readRDS("ayliq.rds")
gelecek          = readRDS("gelecek.rds")
risk             = readRDS("risk.rds")

# Code Academy logosu: sekil kodun icine yazilib (base64), ona gore ayrica fayl lazim deyil
LOGO = "data:image/png;base64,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"

# Reng palitrasi (teqdimatdaki rengler)
TEAL    = "#1A7F8E"
TUND    = "#123B47"
QIRMIZI = "#C0392B"
YASIL   = "#2E8B57"
NARINCI = "#D2691E"
BOZ     = "#C9D6DA"

# Her rengin aciq cuti (kartlarda ve basliqlarda kecid/gradient ucun)
aciq = c("#1A7F8E" = "#3FB6C4", "#123B47" = "#2E6E80", "#C0392B" = "#EF6F5E",
         "#2E8B57" = "#5CC98A", "#D2691E" = "#F4A14C")

# Butun qrafikler ucun eyni gorunus (tema)
tema = theme_minimal(base_size = 14) +
  theme(plot.title    = element_text(face = "bold", colour = TUND, size = 16),
        plot.subtitle = element_text(colour = "gray40"),
        axis.title    = element_text(colour = "gray30"),
        panel.grid.minor = element_blank(),
        legend.position  = "top")

# Cedvel: muellimin komekci vasitesi 3 (DT Buttons) - kopyala, CSV, Excel, cap et duymeleri
# Cedvelde 10 setirden az varsa, sehife duymeleri (Previous / Next) gosterilmir
cedvel_goster = function(melumat) {
  if (nrow(melumat) > 10) {
    duzum = "Bftp"
  } else {
    duzum = "Bft"
  }
  datatable(melumat,
            rownames = FALSE,
            extensions = "Buttons",
            options = list(dom = duzum,
                           buttons = c("copy", "csv", "excel", "print"),
                           pageLength = 10,
                           autoWidth = TRUE,
                           scrollX = TRUE,
                           language = list(search = "Axtar:",
                                           zeroRecords = "Heç nə tapılmadı",
                                           paginate = list(previous = "Əvvəlki",
                                                           `next` = "Növbəti"))))
}

# Ilk sehifedeki reqem karti: rengli ikon + boyuk reqem + kicik yazi
reqem_karti = function(reqem, yazi, ikon, reng) {
  column(3, div(class = "kart",
                style = paste0("background: linear-gradient(135deg, ", reng, ", ", aciq[reng], ");"),
                div(class = "kart-ikon", icon(ikon)),
                div(class = "kart-reqem", reqem),
                div(class = "kart-yazi", yazi)))
}


# ======================= UI obyekti =======================
# Butun hisseler bir sehifededir, asagi yenmek olur.
# Yuxaridaki menyu sabitdir: basanda hemin hisseye kecir.

# Bir hisse: ag kart, ikonlu baslig, sonda "Esas tapinti" qutusu
# --reng ve --fon: bu bolmenin rengi ve onun cox aciq fonu (CSS-de istifade olunur)
hisse = function(id, nomre, basliq, ikon, reng, tapinti, ...) {
  div(id = id, class = "hisse",
      style = paste0("--reng: ", reng, "; --fon: ", reng, "14;"),
      div(class = "hisse-basliq",
          style = paste0("background: linear-gradient(120deg, ", reng, ", ", aciq[reng], ");"),
          div(class = "hisse-ikon", icon(ikon)),
          div(div(class = "hisse-nomre", paste0("Bölmə ", nomre)),
              h2(basliq))),
      div(class = "hisse-icerik", ...,
          div(class = "tapinti",
              icon("lightbulb"),
              strong(" Əsas tapıntı: "), tapinti)))
}

# Anomaliya ucun muqayise: solda "Gozlenilen", sagda "Datada gorduyumuz"
muqayise = function(gozlenilen, gorulen) {
  fluidRow(
    column(6, div(class = "muqayise gozlenen",
                  div(class = "muqayise-basliq", icon("circle-check"), " Gözlənilən"),
                  gozlenilen)),
    column(6, div(class = "muqayise gorulen",
                  div(class = "muqayise-basliq", icon("circle-exclamation"), " Datada gördüyümüz"),
                  gorulen))
  )
}

# Kicik reqem qutusu (anomaliya bolmesinin basinda)
kicik_reqem = function(reqem, yazi) {
  column(4, div(class = "kicik-reqem", div(class = "kr-reqem", reqem), div(class = "kr-yazi", yazi)))
}

# Qrafikin yaninda duran idare paneli (solda) ve qrafik (sagda)
qrafik_setri = function(idare, ...) {
  fluidRow(column(3, wellPanel(idare)),
           column(9, ...))
}

ui <- fluidPage(
  theme = shinytheme("flatly"),
  title = "Synthea Hospital",

  # Sriftler ve CSS: rengler, kartlar, kecid
  tags$head(
    tags$link(rel = "stylesheet",
              href = "https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap"),
    tags$style(HTML("
    html { scroll-behavior: smooth; }
    body { padding-top: 80px; font-family: 'Inter', sans-serif; color: #1F2D33;
           background: linear-gradient(160deg, #E3F1F3 0%, #F6F4F0 50%, #FBEDE6 100%);
           background-attachment: fixed; }

    /* Yuklenende hisseler asagidan yuxari yavas cixir */
    @keyframes cixis { from { opacity: 0; transform: translateY(25px); }
                       to   { opacity: 1; transform: translateY(0); } }
    .bas, .kart, .hisse { animation: cixis 0.8s ease both; }
    h1, h2, h3, h4 { font-family: 'Inter', sans-serif; }

    /* Yuxari menyu: ag fon, solda logo */
    .navbar-default { background: white; border: none; min-height: 64px;
                      box-shadow: 0 2px 12px rgba(0,0,0,0.08); }
    .navbar-brand { text-decoration: none !important; display: flex; align-items: center; height: 64px; padding-top: 0; padding-bottom: 0; }
    .navbar-brand img { height: 38px; }
    .brand-yazi { color: #123B47; font-weight: 700; font-size: 16px; margin-left: 14px;
                  padding-left: 14px; border-left: 2px solid #E3EAEC; }
    .navbar-default .navbar-nav > li > a { color: #123B47; font-weight: 600; line-height: 34px; }
    .navbar-default .navbar-nav > li > a { border-radius: 20px; margin: 15px 3px; padding: 0 14px; }
    .navbar-default .navbar-nav > li > a:hover { color: white; background: #1A7F8E; }
    .navbar-nav { float: right !important; }
    /* Dar ekranda (meselen RStudio pencereside) menyu bir setirde qalsin */
    @media (max-width: 1250px) {
      .brand-yazi { display: none; }
      .navbar-default .navbar-nav > li > a { padding: 0 8px; margin: 15px 1px; font-size: 14px; }
    }

    /* Bas hisse */
    .bas { background: linear-gradient(120deg, #123B47 0%, #1A7F8E 55%, #3FB6C4 100%); color: white;
           padding: 40px 40px; border-radius: 20px; margin-bottom: 25px;
           box-shadow: 0 10px 30px rgba(18,59,71,0.30);
           position: relative; overflow: hidden; }
    /* Bas hissede bezek dairələri */
    .bas::before { content: ''; position: absolute; width: 300px; height: 300px; border-radius: 50%;
                   background: rgba(255,255,255,0.08); top: -120px; right: -60px; }
    .bas::after  { content: ''; position: absolute; width: 180px; height: 180px; border-radius: 50%;
                   background: rgba(244,161,76,0.25); bottom: -90px; left: 55%; }
    .bas .row { position: relative; z-index: 1; }
    .bas h1 { font-weight: 700; margin-top: 2px; font-size: 42px; }
    .xos-geldin { font-size: 22px; font-weight: 600; margin-top: 4px; opacity: 0.95; }
    .bas-melumat { font-size: 16px; opacity: 0.9; margin-top: 12px; line-height: 1.8; }
    .bas-logo { background: white; border-radius: 14px; padding: 18px 22px; text-align: center;
                margin-top: 10px; }
    .bas-logo img { max-width: 100%; height: 60px; }
    .bas-logo div { color: #5A6B71; font-size: 12px; margin-top: 6px; }

    /* Reqem kartlari */
    .kart { border-radius: 18px; padding: 24px 15px; text-align: center; color: white;
            margin-bottom: 25px; box-shadow: 0 8px 20px rgba(0,0,0,0.12);
            transition: transform 0.25s, box-shadow 0.25s; }
    .kart:hover { transform: translateY(-6px); box-shadow: 0 14px 28px rgba(0,0,0,0.18); }
    .kart-ikon { width: 54px; height: 54px; line-height: 54px; border-radius: 50%;
                 background: rgba(255,255,255,0.22); font-size: 22px; margin: 0 auto; }
    .kart-reqem { font-size: 30px; font-weight: 700; margin-top: 10px; white-space: nowrap; }
    .kart-yazi { font-size: 14px; opacity: 0.9; text-transform: uppercase; letter-spacing: 1px; }

    /* Bolmeler */
    .hisse { background: white; border-radius: 20px; margin-bottom: 30px; overflow: hidden;
             box-shadow: 0 8px 24px rgba(0,0,0,0.08); scroll-margin-top: 90px; }
    /* Bolme basligi: bolmenin rengi ile rengli zolaq */
    .hisse-basliq { display: flex; align-items: center; gap: 16px; padding: 20px 32px; color: white; }
    .hisse-ikon { width: 50px; height: 50px; line-height: 50px; border-radius: 14px;
                  background: rgba(255,255,255,0.22); font-size: 21px; text-align: center; }
    .hisse-nomre { font-size: 13px; font-weight: 600; text-transform: uppercase;
                   letter-spacing: 1px; opacity: 0.85; }
    .hisse h2 { margin: 2px 0 0 0; font-weight: 700; color: white; font-size: 26px; }
    .hisse-icerik { padding: 28px 32px 32px 32px; }
    .hisse h4 { color: var(--reng); font-weight: 600; }

    /* Idare panelleri: bolmenin rengine uygun aciq fon */
    .hisse .well { background: var(--fon); border: none; border-left: 5px solid var(--reng);
                   border-radius: 12px; box-shadow: none; }
    .hisse .control-label { font-weight: 600; color: var(--reng); }
    .hisse input[type=checkbox], .hisse input[type=radio] { accent-color: var(--reng); }
    .hisse .irs-bar, .hisse .irs-single, .hisse .irs-handle { background: var(--reng) !important;
                                                            border-color: var(--reng) !important; }
    .shiny-plot-output { margin-bottom: 25px; }

    /* Anomaliya bolmesi: giris, kicik reqemler, duymeler, muqayise qutulari */
    .giris { font-size: 16px; color: #5A6B71; margin-bottom: 18px; }
    .kicik-reqem { background: var(--fon); border-radius: 14px; padding: 16px; text-align: center;
                   margin-bottom: 20px; }
    .kr-reqem { font-size: 34px; font-weight: 700; color: var(--reng); }
    .kr-yazi { font-size: 14px; color: #5A6B71; }
    .hisse .nav-pills { margin-bottom: 20px; }
    .hisse .nav-pills > li > a { border-radius: 25px; margin: 0 8px 8px 0; font-weight: 600;
                                 color: var(--reng); background: var(--fon); }
    .hisse .nav-pills > li.active > a, .hisse .nav-pills > li.active > a:hover,
    .hisse .nav-pills > li.active > a:focus { background: var(--reng); color: white; }
    .muqayise { border-radius: 14px; padding: 16px 20px; margin-bottom: 20px; font-size: 16px;
                min-height: 95px; }
    .muqayise-basliq { font-weight: 700; margin-bottom: 6px; text-transform: uppercase;
                       font-size: 13px; letter-spacing: 1px; }
    .gozlenen { background: #E8F5EE; border-left: 5px solid #2E8B57; }
    .gozlenen .muqayise-basliq { color: #2E8B57; }
    .gorulen { background: #FBEAE8; border-left: 5px solid #C0392B; }
    .gorulen .muqayise-basliq { color: #C0392B; }

    .tapinti { background: var(--fon); border-left: 6px solid var(--reng); padding: 16px 20px;
               margin-top: 25px; border-radius: 10px; font-size: 16px; }
    .tapinti .fa, .tapinti svg { color: var(--reng); }
    .nisan { color: white; padding: 6px 16px; border-radius: 20px; font-size: 18px;
             font-weight: bold; display: inline-block; margin: 10px 0; }
    .risk-reqem { font-size: 52px; font-weight: 700; }

    /* Risk cumlesi ve qeyd */
    .risk-cumle { background: var(--fon); border-radius: 10px; padding: 12px 16px; font-size: 16px;
                  margin: 10px 0; }
    .qeyd { color: #5A6B71; font-size: 13px; }

    /* Telefon ucun (ekran 768 pikselden dar olanda) */
    @media (max-width: 767px) {
      body { padding-top: 120px; }
      .navbar-header { float: none; }
      .navbar-brand { height: 56px; }
      .navbar-nav { float: none !important; display: flex; overflow-x: auto; white-space: nowrap;
                    margin: 0; padding-bottom: 6px; }
      .navbar-nav > li { float: none; }
      .navbar-default .navbar-nav > li > a { margin: 4px 2px; line-height: 30px; }
      .bas { padding: 25px 20px; }
      .bas h1 { font-size: 30px; }
      .xos-geldin { font-size: 18px; }
      .bas-logo { margin-top: 15px; }
      .bas-logo img { height: 40px; }
      .hisse { scroll-margin-top: 130px; }
      .hisse-basliq, .hisse-icerik { padding-left: 18px; padding-right: 18px; }
      .hisse h2 { font-size: 21px; }
      .kart-reqem { font-size: 26px; }
    }

    /* Cedveller */
    table.dataTable thead th { background: var(--reng); color: white; border-bottom: none !important; }
    .dt-buttons .dt-button, .dt-buttons .btn { background: var(--reng) !important; color: white !important;
                                               border: none !important; border-radius: 8px !important;
                                               margin-right: 6px; padding: 5px 14px; }
    table.dataTable tbody tr:hover { background: var(--fon) !important; }

    /* Asagi hisse */
    .alt { text-align: center; color: #5A6B71; padding: 25px 0 35px 0; font-size: 14px; }
    .alt img { height: 26px; margin-bottom: 8px; }
  "))),

  # Yuxaridaki sabit menyu: solda logo, sagda kecidler
  tags$nav(class = "navbar navbar-default navbar-fixed-top",
           div(class = "container-fluid",
               div(class = "navbar-header",
                   tags$a(class = "navbar-brand", href = "#umumi",
                          img(src = LOGO, alt = "Code Academy"),
                          span(class = "brand-yazi", "Synthea Hospital Data"))),
               tags$ul(class = "nav navbar-nav",
                       tags$li(tags$a(href = "#umumi", "Ümumi baxış")),
                       tags$li(tags$a(href = "#deskriptiv", "Deskriptiv")),
                       tags$li(tags$a(href = "#anomaliya", "Anomaliyalar")),
                       tags$li(tags$a(href = "#ferziyye", "Fərziyyələr")),
                       tags$li(tags$a(href = "#proqnoz", "Proqnoz")),
                       tags$li(tags$a(href = "#risk", "Risk"))
               )
           )
  ),

  # 0. Umumi baxis: rengli bas hisse (solda yazi, sagda logo) + reqem kartlari
  div(id = "umumi", class = "bas",
      fluidRow(
        column(9,
               div(class = "xos-geldin", "Xoş gəlmisiniz!"),
               h1("Synthea Hospital"),
               div(class = "bas-melumat",
                   "Pasiyentlər, həkim müraciətləri və sağlamlıq göstəriciləri", br(),
                   icon("calendar"), " Məlumat dövrü: 24.05.2010 – 24.05.2017")),
        column(3,
               div(class = "bas-logo",
                   img(src = LOGO, alt = "Code Academy")))
      )
  ),
  fluidRow(
    reqem_karti(format(kartlar$pasiyent, big.mark = " "), "pasiyent", "user-group", TEAL),
    reqem_karti(format(kartlar$muraciet, big.mark = " "), "həkim müraciəti", "hospital", TUND),
    reqem_karti(format(kartlar$olum, big.mark = " "), "ölüm halı", "heart-pulse", QIRMIZI),
    reqem_karti("7 il", "müşahidə dövrü", "calendar", NARINCI)
  ),

  # 1. Deskriptiv
  hisse("deskriptiv", 1, "Deskriptiv təhlil", "chart-bar", TEAL,
        "Ölüm payı yaşla kəskin artır: 90+ yaşda 74%-ə çatır. Qadınlar kişilərdən orta hesabla 2 il çox yaşayır.",
        # Her idare paneli oz qrafikinin yanindadir
        qrafik_setri(
          radioButtons(inputId = "cins", label = "Cins seçin",
                       choices = c("Hamısı", "Qadın", "Kişi"), selected = "Hamısı"),
          plotOutput(outputId = "yas_cins_plot")
        ),
        plotOutput(outputId = "olum_payi_plot"),
        qrafik_setri(
          checkboxGroupInput(inputId = "xestelik", label = "Xəstəlikləri seçin",
                             choices = unique(as.character(tab_xestelik$xestelik)),
                             selected = unique(as.character(tab_xestelik$xestelik))),
          plotOutput(outputId = "xestelik_plot")
        ),
        qrafik_setri(
          sliderInput(inputId = "top_n", label = "Neçə ölüm səbəbi göstərilsin?",
                      min = 3, max = nrow(tab_olum), value = 6, step = 1),
          plotOutput(outputId = "olum_plot")
        ),
        DTOutput(outputId = "olum_table")
  ),

  # 2. Anomaliyalar
  hisse("anomaliya", 2, "Anomaliyalar", "triangle-exclamation", QIRMIZI,
        "Datada 15 növ problem tapıldı. Yuxarı təzyiq heç vaxt 100-dən aşağı düşmür: 95–99 arası 0, düz 100-də isə 1 399 pasiyent var.",
        p(class = "giris", "Real həyatda gözlədiyimiz ilə datada gördüyümüzü müqayisə etdik.",
          "Aşağıdakı düymələrdən birini seçin."),
        # Basda 3 esas reqem
        fluidRow(
          kicik_reqem("15", "növ problem tapıldı"),
          kicik_reqem("0", "pasiyentin yuxarı təzyiqi 95–99 arasıdır"),
          kicik_reqem("1 399", "pasiyentin yuxarı təzyiqi düz 100-dür")
        ),
        # Her anomaliya ayrica duymede (tab): izah + qrafik
        tabsetPanel(type = "pills",
          tabPanel(title = tagList(icon("arrow-down"), " Təzyiq 100-dən aşağı düşmür"),
                   muqayise("Bəzi sağlam insanlarda yuxarı təzyiq 90–99 arasında olur.",
                            "Heç bir pasiyentin yuxarı təzyiqi 100-dən aşağı deyil, düz 100-də isə çox pasiyent var."),
                   plotOutput(outputId = "sinir_plot")),
          tabPanel(title = tagList(icon("child"), " Uşaqlarda təzyiq"),
                   muqayise("Uşaqlarda təzyiq yaşa görə dəyişir: kiçik uşaqlarda daha aşağı olur.",
                            "Uşaqlarda təzyiq yaşdan asılı olmayaraq eynidir: təxminən 120/80."),
                   plotOutput(outputId = "usaq_plot")),
          tabPanel(title = tagList(icon("person"), " Böyüklərdə təzyiq"),
                   muqayise("Yaş artdıqca yuxarı təzyiq adətən artır.",
                            "Böyüklərdə təzyiq yaşla demək olar ki, artmır."),
                   plotOutput(outputId = "boyuk_plot")),
          tabPanel(title = tagList(icon("snowflake"), " Tənəffüs infeksiyaları"),
                   muqayise("Qış aylarında tənəffüs infeksiyaları daha çox olur.",
                            "Qış aylarında digər aylara görə artım görünmür."),
                   plotOutput(outputId = "tenef_plot"))
        ),
        h4("Outlier-lər (IQR metodu)"),
        DTOutput(outputId = "iqr_table")
  ),

  # 3. Ferziyyeler
  hisse("ferziyye", 3, "Fərziyyələr", "flask", YASIL,
        "5 fərziyyədən 3-ü təsdiqləndi, 1-i qismən təsdiqləndi, 1-i təsdiqlənmədi.",
        sidebarLayout(
          sidebarPanel(
            selectInput(inputId = "ferziyye", label = "Fərziyyə seçin",
                        choices = ferziyyeler$ferziyye),
            p("Qayda: p-dəyəri 0.05-dən kiçikdirsə, fərq təsadüfi deyil.")
          ),
          mainPanel(
            uiOutput(outputId = "ferziyye_netice"),
            h4(textOutput(outputId = "ferziyye_test")),
            plotOutput(outputId = "ferziyye_plot"),
            h4("Bütün fərziyyələr"),
            DTOutput(outputId = "ferziyye_table")
          )
        )
  ),

  # 4. Proqnoz
  hisse("proqnoz", 4, "Proqnoz", "chart-line", NARINCI,
        "2017-ci il üçün təxminən 180 026 müraciət gözlənilir. Model görmədiyi 12 ayda orta hesabla 0.63% xəta etdi.",
        qrafik_setri(
          selectInput(inputId = "il", label = "İl seçin",
                      choices = 2011:2017, selected = 2016),
          plotOutput(outputId = "deyisme_plot")
        ),
        qrafik_setri(
          tagList(
            selectInput(inputId = "ay", label = "2017-ci il üçün ay seçin",
                        choices = format(gelecek$ay, "%Y-%m")),
            checkboxInput(inputId = "aralig", label = "95% aralığı göstər", value = TRUE)
          ),
          h4(textOutput(outputId = "proqnoz_text")),
          plotOutput(outputId = "proqnoz_plot")
        ),
        DTOutput(outputId = "proqnoz_table")
  ),

  # 5. Urek-damar riski
  hisse("risk", 5, "Ürək-damar riski", "heart", QIRMIZI,
        "Ən riskli qrup 70+ yaşlı, ağır hipertoniyası olan kişilərdir: 6.18%. Kişilərdə risk təxminən 3 dəfə çoxdur.",
        sidebarLayout(
          sidebarPanel(
            numericInput(inputId = "yas", label = "Yaş", value = 50, min = 18, max = 110),
            selectInput(inputId = "risk_cins", label = "Cins",
                        choices = c("Kişi", "Qadın")),
            selectInput(inputId = "hipertoniya", label = "Ağır hipertoniya (140/90 və yuxarı)",
                        choices = c("Ağır hipertoniya var", "Ağır hipertoniya yoxdur"))
          ),
          mainPanel(
            uiOutput(outputId = "risk_text"),
            p(class = "qeyd", icon("circle-info"),
              " Bu, datada müşahidə olunan paydır, tibbi proqnoz deyil."),
            h4(textOutput(outputId = "risk_muqayise")),
            plotOutput(outputId = "risk_plot")
          )
        )
  ),

  # Asagi hisse: logo, data menbeyi
  div(class = "alt",
      img(src = LOGO, alt = "Code Academy"), br(),
      "Bütün məlumatlar Synthea sintetik datasına əsaslanır və həqiqi pasiyentlərə aid deyil.")
)


# ======================= Server obyekti =======================
server <- function(input, output) {

  # ---------- 1. Deskriptiv ----------
  output$yas_cins_plot <- renderPlot({
    if (input$cins == "Hamısı") {
      cedvel = tab_yas_cins
    } else {
      cedvel = tab_yas_cins[cins == input$cins]
    }
    ggplot(cedvel, aes(x = yas_qrup, y = pasiyent_sayi, fill = cins)) +
      geom_col(position = "dodge") +
      geom_text(aes(label = pasiyent_sayi), position = position_dodge(width = 0.9),
                vjust = -0.4, size = 3) +
      scale_fill_manual(values = c("Kişi" = TEAL, "Qadın" = NARINCI)) +
      labs(title = "Sağ pasiyentlərin yaş və cins quruluşu",
           x = "Yaş qrupu", y = "Pasiyent sayı", fill = "") +
      tema
  })

  output$olum_payi_plot <- renderPlot({
    ggplot(tab_olum_payi, aes(x = yas_cat, y = olum_payi, group = 1)) +
      geom_line(colour = BOZ, linewidth = 1) +
      geom_point(colour = QIRMIZI, size = 3) +
      geom_text(aes(label = paste0(olum_payi, "%")), vjust = -1, size = 3.5) +
      scale_x_discrete(labels = c("0-9", "10-19", "20-29", "30-39", "40-49",
                                  "50-59", "60-69", "70-79", "80-89", "90+")) +
      expand_limits(y = c(0, 80)) +
      labs(title = "Ölüm payı: hər yaş qrupunda vəfat edənlərin faizi",
           x = "Yaş qrupu", y = "Ölüm payı (%)") +
      tema
  })

  output$xestelik_plot <- renderPlot({
    cedvel = tab_xestelik[xestelik %in% input$xestelik]
    ggplot(cedvel, aes(x = yas_cat, y = pay, colour = xestelik, group = xestelik)) +
      geom_line(linewidth = 1) +
      geom_point(size = 2) +
      geom_text(aes(label = paste0(pay, "%")), vjust = -1, size = 3, colour = "black") +
      scale_x_discrete(labels = c("18-29", "30-39", "40-49", "50-59", "60-69", "70-79", "80-89", "90+")) +
      scale_colour_manual(values = c("Piylənmə" = NARINCI, "Hipertoniya" = QIRMIZI,
                                     "Diabet" = TEAL)) +
      expand_limits(y = c(0, 105)) +
      labs(title = "Yetkinlərdə xəstəliklərin yaşa görə payı",
           x = "Yaş qrupu", y = "Pasiyentlərin payı (%)", colour = "") +
      tema
  })

  output$olum_plot <- renderPlot({
    cedvel = tab_olum[order(-olum_sayi)][1:input$top_n]
    ggplot(cedvel, aes(x = reorder(sebeb_az, olum_sayi), y = olum_sayi)) +
      geom_col(fill = TEAL) +
      geom_text(aes(label = paste0(olum_sayi, " (", pay, "%)")), hjust = -0.1, size = 3.5) +
      coord_flip() +
      expand_limits(y = 4200) +
      labs(title = paste("Ən çox ölümə səbəb olan", input$top_n, "xəstəlik"),
           subtitle = "Yalnız səbəbi yazılmış ölüm halları",
           x = "", y = "Ölüm sayı") +
      tema
  })

  output$olum_table <- renderDT({
    cedvel_goster(tab_olum[, .(`Ölüm səbəbi` = sebeb_az, Say = olum_sayi, `Pay (%)` = pay,
                           `Median ölüm yaşı` = median_yas)])
  })

  # ---------- 2. Anomaliyalar ----------
  # 1) Yuxari tezyiq: duz 100 qirmizi rengdedir
  output$sinir_plot <- renderPlot({
    ggplot(tab_sinir, aes(x = factor(sbp), y = pasiyent_sayi, fill = sbp == 100)) +
      geom_col() +
      geom_text(aes(label = pasiyent_sayi), vjust = -0.4, size = 3.5) +
      scale_fill_manual(values = c("FALSE" = TEAL, "TRUE" = QIRMIZI), guide = "none") +
      labs(title = "Yuxarı təzyiqi 100-dən aşağı olan pasiyent yoxdur",
           subtitle = "Qırmızı: düz 100",
           x = "Yuxarı təzyiq (mmHg)", y = "Pasiyent sayı") +
      tema
  })

  # 2) Usaqlarda tezyiq
  output$usaq_plot <- renderPlot({
    ggplot(tab_usaq_tezyiq, aes(x = olcu_yasi, y = median_deyer, colour = tezyiq)) +
      geom_line(linewidth = 1) +
      geom_point(size = 2) +
      expand_limits(y = c(60, 140)) +
      labs(title = "Uşaqlarda təzyiq yaşdan asılı olmayaraq eynidir: ~120/80",
           x = "Ölçmə anındakı yaş", y = "Median təzyiq (mmHg)", colour = "") +
      tema
  })

  # 3) Boyuklerde tezyiq
  output$boyuk_plot <- renderPlot({
    ggplot(tab_boyuk_tezyiq, aes(x = olcu_yasi, y = median_deyer)) +
      geom_point(colour = TEAL, size = 2.5) +
      geom_smooth(method = "lm", se = FALSE, colour = QIRMIZI) +
      expand_limits(y = c(100, 140)) +
      labs(title = "Böyüklərdə təzyiq yaşla demək olar ki, artmır",
           x = "Ölçmə anındakı yaş", y = "Median yuxarı təzyiq (mmHg)") +
      tema
  })

  # 4) Teneffus infeksiyalari
  output$tenef_plot <- renderPlot({
    ggplot(tenef_orta, aes(x = ay_adi, y = gunluk_orta, fill = qis)) +
      geom_col() +
      geom_text(aes(label = gunluk_orta), vjust = -0.4, size = 3.5) +
      scale_fill_manual(values = c("Qış ayları" = "#8CC9D1", "Digər aylar" = TEAL)) +
      labs(title = "Tənəffüs infeksiyalarında qış zirvəsi yoxdur",
           x = "", y = "Gündə orta infeksiya müraciəti", fill = "") +
      tema
  })

  output$iqr_table <- renderDT({
    cedvel_goster(tab_iqr[, .(`Göstərici` = gosterici, Say = say, Q1 = q1, Q3 = q3,
                          `Alt hədd` = alt_hedd, `Üst hədd` = ust_hedd,
                          `Alt outlier` = alt_outlier, `Üst outlier` = ust_outlier,
                          `Outlier %` = outlier_faizi)])
  })

  # ---------- 3. Ferziyyeler ----------
  # Netice rengli nisan kimi: yasil - tesdiqlendi, narinci - qismen, qirmizi - tesdiqlenmedi
  output$ferziyye_netice <- renderUI({
    secilen = ferziyyeler[ferziyye == input$ferziyye]
    if (grepl("mədi", secilen$netice, ignore.case = TRUE)) {
      reng = QIRMIZI
    } else if (grepl("qismən", secilen$netice, ignore.case = TRUE)) {
      reng = NARINCI
    } else {
      reng = YASIL
    }
    span(class = "nisan", style = paste0("background:", reng, ";"), secilen$netice)
  })

  output$ferziyye_test <- renderText({
    secilen = ferziyyeler[ferziyye == input$ferziyye]
    paste0("Test: ", secilen$test, ", ", secilen$p_deyeri)
  })

  output$ferziyye_plot <- renderPlot({
    nomre = ferziyyeler[ferziyye == input$ferziyye, no]

    if (nomre == 1) {
      ggplot(tab_f1, aes(x = cins, y = orta_olum_yasi)) +
        geom_col(fill = TEAL, width = 0.5) +
        geom_text(aes(label = orta_olum_yasi), vjust = -0.4, size = 5) +
        expand_limits(y = 70) +
        labs(x = "", y = "Orta ölüm yaşı") +
        tema

    } else if (nomre == 2) {
      ggplot(tab_f3, aes(x = piylenme, y = olum_payi)) +
        geom_col(fill = TEAL, width = 0.5) +
        geom_text(aes(label = paste0(olum_payi, "%")), vjust = -0.4, size = 5) +
        expand_limits(y = 12) +
        labs(x = "", y = "Ölüm payı (%)") +
        tema

    } else if (nomre == 3) {
      ggplot(tab_f4, aes(x = cins, y = urek_damar_payi)) +
        geom_col(fill = QIRMIZI, width = 0.5) +
        geom_text(aes(label = paste0(urek_damar_payi, "%")), vjust = -0.4, size = 5) +
        expand_limits(y = 50) +
        labs(x = "", y = "Ürək-damar səbəbli ölümlərin payı (%)") +
        tema

    } else if (nomre == 4) {
      ggplot(tab_f5, aes(x = tezyiq_cat, y = diabet_payi, fill = tezyiq_cat == "Hipertoniya 2")) +
        geom_col(width = 0.6) +
        geom_text(aes(label = paste0(diabet_payi, "%")), vjust = -0.4, size = 5) +
        scale_fill_manual(values = c("FALSE" = TEAL, "TRUE" = QIRMIZI), guide = "none") +
        expand_limits(y = 22) +
        labs(x = "Təzyiq kateqoriyası", y = "Diabetli pasiyentlərin payı (%)") +
        tema

    } else {
      ggplot(tab_olum, aes(x = reorder(sebeb_az, median_yas), y = median_yas)) +
        geom_col(fill = YASIL) +
        geom_text(aes(label = median_yas), hjust = -0.2, size = 4) +
        coord_flip() +
        expand_limits(y = 95) +
        labs(x = "", y = "Median ölüm yaşı") +
        tema
    }
  })

  output$ferziyye_table <- renderDT({
    cedvel_goster(ferziyyeler[, .(`Fərziyyə` = ferziyye, Test = test,
                              `p-dəyəri` = p_deyeri, `Nəticə` = netice)])
  })

  # ---------- 4. Proqnoz ----------
  # Her ay evvelki aya nisbeten nece faiz deyisib: artim yasil, azalma qirmizi
  output$deyisme_plot <- renderPlot({
    cedvel = copy(ayliq)[order(ay)]
    cedvel[, deyisme := round(100 * (muraciet_sayi / shift(muraciet_sayi) - 1), 1)]
    cedvel = cedvel[year(ay) == input$il]
    cedvel[, istiqamet := ifelse(deyisme >= 0, "Artım", "Azalma")]
    cedvel[, ay_adi := factor(month(ay), levels = 1:12,
                              labels = c("Yan", "Fev", "Mar", "Apr", "May", "İyn",
                                         "İyl", "Avq", "Sen", "Okt", "Noy", "Dek"))]

    ggplot(cedvel, aes(x = ay_adi, y = deyisme, fill = istiqamet)) +
      geom_col() +
      geom_hline(yintercept = 0, colour = TUND) +
      geom_text(aes(label = paste0(deyisme, "%"), vjust = ifelse(deyisme >= 0, -0.4, 1.3)),
                size = 3.5) +
      scale_fill_manual(values = c("Artım" = YASIL, "Azalma" = QIRMIZI)) +
      expand_limits(y = c(-12, 12)) +
      labs(title = paste(input$il, "- hər ay əvvəlki aya nisbətən müraciət sayının dəyişməsi"),
           subtitle = "Yaşıl: artım, qırmızı: azalma",
           x = "", y = "Dəyişmə (%)", fill = "") +
      tema
  })

  output$proqnoz_text <- renderText({
    secilen = gelecek[format(ay, "%Y-%m") == input$ay]
    paste0(input$ay, " üçün proqnoz: ", secilen$proqnoz, " müraciət (95% aralıq: ",
           secilen$alt_hedd, " – ", secilen$ust_hedd, ")")
  })

  output$proqnoz_plot <- renderPlot({
    faktiki = ayliq[ay >= max(ay) - 730, .(ay, say = muraciet_sayi, tip = "Faktiki")]
    proqnoz = gelecek[, .(ay, say = proqnoz, tip = "Proqnoz")]
    qrafik  = rbind(faktiki, proqnoz)

    p = ggplot(qrafik, aes(x = ay, y = say, colour = tip)) +
      geom_line(linewidth = 1) +
      geom_point(size = 1.5)

    # 95% araligi yalniz isare qoyulanda gosterilir
    if (input$aralig) {
      p = p + geom_ribbon(data = gelecek, aes(x = ay, ymin = alt_hedd, ymax = ust_hedd),
                          fill = NARINCI, alpha = 0.15, inherit.aes = FALSE)
    }

    p +
      geom_point(data = gelecek[format(ay, "%Y-%m") == input$ay], aes(x = ay, y = proqnoz),
                 colour = QIRMIZI, size = 5, inherit.aes = FALSE) +
      scale_colour_manual(values = c("Faktiki" = TUND, "Proqnoz" = NARINCI)) +
      expand_limits(y = 0) +
      labs(title = "Son 2 il faktiki və 2017-ci ilin qalan aylarının proqnozu",
           subtitle = "Qırmızı nöqtə: seçilən ay",
           x = "Ay", y = "Aylıq müraciət sayı", colour = "") +
      tema
  })

  output$proqnoz_table <- renderDT({
    cedvel_goster(gelecek[, .(Ay = format(ay, "%Y-%m"), Proqnoz = proqnoz,
                          `Alt hədd (95%)` = alt_hedd, `Üst hədd (95%)` = ust_hedd)])
  })

  # ---------- 5. Risk ----------
  # Risk reqemi riske gore reng deyisir: 1%-den az yasil, 1-3% narinci, 3%-den cox qirmizi
  # Yazilan yasa gore yas qrupu tapilir
  yas_qrupu_secilen = reactive({
    validate(need(!is.na(input$yas) & input$yas >= 18, "Yaş 18 və ya daha çox olmalıdır."))
    if (input$yas < 45) {
      "18-44"
    } else if (input$yas < 70) {
      "45-69"
    } else {
      "70+"
    }
  })

  # Secilen qrupun setri
  risk_secilen = reactive({
    risk[yas_qrupu == yas_qrupu_secilen() & cins == input$risk_cins &
           agir_hipertoniya == input$hipertoniya]
  })

  output$risk_text <- renderUI({
    secilen = risk_secilen()
    if (secilen$risk_faizi < 1) {
      reng = YASIL
    } else if (secilen$risk_faizi < 3) {
      reng = NARINCI
    } else {
      reng = QIRMIZI
    }
    div(div(class = "risk-reqem", style = paste0("color:", reng, ";"),
            paste0(secilen$risk_faizi, "%")),
        p(paste0("Ürək-damar səbəbli ölüm riski (", secilen$olen_sayi, " / ",
                 secilen$pasiyent_sayi, " pasiyent)")),
        div(class = "risk-cumle",
            paste0("Sizin qrupunuzda (", input$risk_cins, ", ", yas_qrupu_secilen(), " yaş, ",
                   tolower(input$hipertoniya), ") hər 1 000 nəfərdən ",
                   round(1000 * secilen$olen_sayi / secilen$pasiyent_sayi),
                   " nəfər ürək-damar səbəbli vəfat edib.")))
  })

  output$risk_muqayise <- renderText({
    secilen = risk_secilen()
    en_az = min(risk$risk_faizi)
    paste0("Bu, ən az riskli qrupdan (", en_az, "%) ",
           round(secilen$risk_faizi / en_az, 1), " dəfə çoxdur.")
  })

  # Her yas qrupunda: Kisi ve Qadin, iki reng hipertoniyaya gore.
  # Secilen qrup tund, qalanlari solgun gorunur.
  output$risk_plot <- renderPlot({
    risk[, secilib := yas_qrupu == yas_qrupu_secilen() & cins == input$risk_cins &
           agir_hipertoniya == input$hipertoniya]

    ggplot(risk, aes(x = cins, y = risk_faizi, fill = agir_hipertoniya, alpha = secilib)) +
      geom_col(position = position_dodge(width = 0.9)) +
      geom_text(aes(label = paste0(risk_faizi, "%")), position = position_dodge(width = 0.9),
                vjust = -0.4, size = 3.5, alpha = 1) +
      facet_wrap(~yas_qrupu) +
      scale_fill_manual(values = c("Ağır hipertoniya var" = QIRMIZI,
                                   "Ağır hipertoniya yoxdur" = TEAL)) +
      scale_alpha_manual(values = c("FALSE" = 0.35, "TRUE" = 1), guide = "none") +
      expand_limits(y = 7) +
      labs(title = "Yaş qrupu, cins və hipertoniyaya görə risk",
           subtitle = "Seçilən qrup tünd rəngdədir, qalanları solğundur",
           x = "", y = "Ürək-damar səbəbli ölüm payı (%)", fill = "") +
      tema +
      theme(strip.text = element_text(face = "bold", colour = TUND, size = 13),
            axis.text.x = element_text(size = 12))
  })
}

# Tetbiqi aktivlesdiririk
shinyApp(ui = ui, server = server)
