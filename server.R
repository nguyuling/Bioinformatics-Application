server <- function(input, output, session) {
    output$taxa_table <- renderDT({
        req(input$taxa_file, input$taxa_level)
        first_line <- readLines(input$taxa_file$datapath, n = 1, warn = FALSE)  # to handle qiime header
        df <- if (startsWith(first_line, "# Constructed from biom")) {
            d <- read.delim(input$taxa_file$datapath, skip = 1, check.names = FALSE, quote = "", comment.char = "")
            d
        } else read_input_file(input$taxa_file)
        names(df)[1] <- input$taxa_level
        datatable(df, options = list(scrollX = TRUE))
    })
}