library(shiny)
library(DT)
library(shinyWidgets)
library(biomformat)
library(rhdf5)
library(bslib)
library(bsicons)
library(ggplot2)

# to read csv, tsv file and return its content
read_input_file <- function(input_file) {
    file_extension <- tolower(tools::file_ext(input_file$name))
    content <- if (file_extension == "csv") {
        read.csv(input_file$datapath, check.names = FALSE)
    } else {
        read.delim(input_file$datapath, check.names = FALSE)
    }
    content
}