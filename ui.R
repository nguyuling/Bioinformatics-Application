ui <- page_navbar(
    nav_panel(
        "Taxonomic Composition",
        navset_card_underline(
            nav_panel(
                "Dataset and Parameter",
                page_fluid(
                    fileInput("taxa_file", label = "Upload taxonomic profile (*.csv or *.tsv):", accept = c(".csv", ".tsv"), width = NULL, buttonLabel = "browse", placeholder = "no taxa profile selected yet"),
                    fileInput("metadata_file", label = "Upload metadata (*.csv or *.tsv):", accept = c(".csv", ".tsv"), width = NULL, buttonLabel = "browse", placeholder = "no metadata selected yet"),
                    sliderTextInput("rank_level", label = "Taxonomic rank:", choices = c("Kingdom", "Phylum", "Class", "Order", "Family", "Genus", "Species"), selected = "Class", grid = TRUE, force_edges = TRUE, width = NULL, dragRange = FALSE),
                    DTOutput("taxa_table"),
                    DTOutput("metadata_table"),
                    textAreaInput("plot_title", label = "Plot title:", placeholder = "Taxonomic Composition of...")
                )
                
            ),
            nav_panel("Pie chart", "Page A content"),
            nav_panel("Sankey diagram", "Page B content"),
            nav_panel("Stacked barplot", "Page C content"),
            nav_panel("Heatmap", "Page D content")
        )
    ),
    nav_panel(
        "ASV Correlation",
        navset_card_underline(
            nav_panel("Dataset and Parameter", "Data param"),
            nav_panel("Correlogram", "Page A content"),
            nav_panel("Network analysis plot", "Page B content")
        )
    ),
    nav_panel(
        "Alpha Diversity",
        navset_card_underline(
            nav_panel("Dataset and Parameter", "Data param"),
            nav_panel("Scatter plot and boxplot", "Page A content"),
            nav_panel("Violin plot", "Page B content")
        )
    ),
    nav_panel(
        "Beta Diversity",
        navset_card_underline(
            nav_panel("Dataset and Parameter", "Data param"),
            nav_panel("PCoA", "Page A content"),
            nav_panel("Dendogram", "Page B content")
        )
    ),
    nav_panel(
        "Differential Abundance",
        navset_card_underline(
            nav_panel("Dataset and Parameter", "Data param"),
            nav_panel("Volcano plot", "Page A content"),
            nav_panel("Barplot", "Page B content")
        )
    )
)