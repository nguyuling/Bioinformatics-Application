source("ui_taxa.R", local = TRUE)
source("ui_asv.R", local = TRUE)
source("ui_alpha.R", local = TRUE)
source("ui_beta.R", local = TRUE)
source("ui_da.R", local = TRUE)

ui <- page_navbar(
    title = NULL,
    nav_panel("Taxonomic Composition", ui_taxa()),
    nav_panel("ASV Correlation", ui_asv()),
    nav_panel("Alpha Diversity", ui_alpha()),
    nav_panel("Beta Diversity", ui_beta()),
    nav_panel("Differential Abundance", ui_da()),
    nav_spacer(),
    nav_item(tags$strong("Bioinformatics Visualization")),
    nav_item(
        tags$a(
            href = "https://github.com/nguyuling/Bioinformatics-Application",
            target = "_blank",
            rel = "noopener",
            title = "View project on GitHub",
            bs_icon("github", size = "1.4em")
        )
    )
)