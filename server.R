server <- function(input, output, session) {
    output$taxa_table <- renderDT({
        req(input$taxa_file)
        datatable(read_input_file(input$taxa_file), options = list(scrollX = TRUE))
    })
    
    output$metadata_table <- renderDT({
        req(input$metadata_file)
        datatable(read_input_file(input$metadata_file), options = list(scrollX = TRUE))
    })
}