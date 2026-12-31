ui_taxa <- function() {
    navset_card_underline(
        # ————————————————————————————————— Dataset and Settings —————————————————————————————————
        nav_panel(
            "Dataset and Settings",
            page_fluid(
                fileInput("taxa_file", label = "Taxonomic profile (*.csv, *.tsv):", accept = c(".csv", ".tsv"), width = NULL, buttonLabel = "browse", placeholder = "no taxa profile selected yet"),
                fileInput("metadata_file", label = "Metadata (*.csv or *.tsv):", accept = c(".csv", ".tsv"), width = NULL, buttonLabel = "browse", placeholder = "no metadata selected yet"),
                sliderTextInput("taxa_level", label = "Taxonomic level:", choices = c("Kingdom", "Phylum", "Class", "Order", "Family", "Genus", "Species"), selected = "Class", grid = TRUE, force_edges = TRUE, width = NULL, dragRange = FALSE),
                selectInput("group_col", label = "Grouping column(s) from metadata:", choices = c("Habitat", "Month", "Treated", "Controlled"), multiple = TRUE),
                checkboxInput("drop_na", label = "Exclude samples with NULL value at grouping column(s)?", value = TRUE),
                numericInput("top_n", label = "Top n taxa to show:", value = 10, min = 0, max = 15),
                textInput("other_n", label = "Label for taxa below top n:", value = "Other"),
                DTOutput("taxa_table"),
                DTOutput("metadata_table"),
                textAreaInput("plot_title", label = "Plot title:", placeholder = "Taxonomic Composition of..."),
                checkboxInput("sample_size", label = "Show group sample size in plot title?", value = FALSE),
                textInput("x_title", label = "X-axis title:", value = "Sample"),
                textInput("y_title", label = "Y-axis title:", value = "Relative Abundance (%)"),
                selectInput("x_label", label = "X-axis label:", choices = c("every 10%", "every 20%", "every 25%")),
                textInput("lg_title", label = "Legend title:", value = "Taxonomy Class")
            )
        ),
        
        # —————————————————————————————————————— Pie Chart —————————————————————————————————————
        nav_panel("Pie chart", "Page A content"),
        # ——————————————————————————————————— Sankey Diagram ———————————————————————————————————
        nav_panel("Sankey diagram", "Page B content"),
        # —————————————————————————————————— Stacked Barplot ———————————————————————————————————
        nav_panel("Stacked barplot", "Page C content"),
        # ————————————————————————————————————— Heatmap ————————————————————————————————————————
        nav_panel("Heatmap", "Page D content")
    )
}