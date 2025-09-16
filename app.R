# app.R — Parv Sachdeva | Shiny App Portfolio (bslib)
# ---------------------------------------------------

library(shiny)
library(bslib)
library(htmltools)

app_list <- list(
  "RNAApp_Shiny"           = "https://01987d73-5f8b-5123-753b-7dae5c1b39c3.share.connect.posit.cloud/",
  "Biodiversity_App_Shiny" = "https://01926389-7248-1872-23fa-dbfb66268249.share.connect.posit.cloud/",
  "AirQualityIndex_Shiny"  = "https://019262e2-ca35-7891-c72b-34b8bd83b20f.share.connect.posit.cloud/"
)

my_theme <- bs_theme(
  version = 5,
  bootswatch = "cosmo"
)

to_id <- function(x) gsub("[^A-Za-z0-9_]+", "_", x)

ui <- tagList(
  page_sidebar(
    title = "Parv Sachdeva - App Portfolio",
    theme = my_theme,
    collapsible = TRUE,
    sidebar_width = 220,
    sidebar = sidebar(
      lapply(names(app_list), function(nm) {
        id <- paste0("sel_", to_id(nm))
        url <- app_list[[nm]]
        div(class = "d-flex align-items-center justify-content-between mb-2",
          actionLink(inputId = id, label = nm, class = "btn btn-link p-0 text-start"),
          tags$a(href = url, target = "_blank", rel = "noopener",
            title = paste0("Open ", nm, " in new tab"),
            icon("external-link-alt", class = "text-muted")
          )
        )
      })
    ),
    layout_column_wrap(
      width = 1,
      card(
        card_header(h4("Portfolio Preview")),
        card_body_fill(
          uiOutput("current_header"),
          div(style = "flex-grow:1;", uiOutput("frame"))
        )
      )
    )
  ),
  # Proper footer outside page_sidebar
  div(
    style = "text-align:center; padding:10px; font-size:0.9em; color:#666;",
    HTML(paste0("© ", format(Sys.Date(), "%Y"), " Parv Sachdeva"))
  )
)

server <- function(input, output, session) {
  current <- reactiveVal(list(name = names(app_list)[1], url = app_list[[1]]))

  lapply(names(app_list), function(nm) {
    id <- paste0("sel_", to_id(nm))
    observeEvent(input[[id]], {
      current(list(name = nm, url = app_list[[nm]]))
    }, ignoreInit = TRUE)
  })

  output$current_header <- renderUI({
    app <- current()
    div(
      class = "d-flex align-items-center justify-content-between mb-2",
      strong(app$name),
      tags$a(href = app$url, target = "_blank", rel = "noopener",
        class = "btn btn-sm btn-outline-primary",
        "Open in new tab ↗"
      )
    )
  })

  output$frame <- renderUI({
    app <- current()
    tags$iframe(
      src = app$url,
      style = "width:100%; height:80vh; border:0;",
      title = paste(app$name, "preview")
    )
  })
}

shinyApp(ui, server)
