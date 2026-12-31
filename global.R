library(shiny)
library(DT)
library(shinyWidgets)
library(biomformat)
library(rhdf5)
library(bslib)
library(bsicons)
library(ggplot2)

# to read csv, tsv file and return its content
# to read csv and tsv file and return its content
read_input_file <- function(input_file) {
    file_extension <- tolower(tools::file_ext(input_file$name))
    content <- if (file_extension == "csv") {
        read.csv(input_file$datapath, check.names = FALSE)
    } else {
        first_line <- readLines(input_file$datapath, n = 1, warn = FALSE)
        if (startsWith(first_line, "# Constructed from biom")) {
            df <- read.delim(input_file$datapath, skip = 1, check.names = FALSE, quote = "", comment.char = "")
            names(df)[1] <- "Feature.ID"
            df
        } else {
            read.delim(input_file$datapath, check.names = FALSE)
        }
    }
    content
}