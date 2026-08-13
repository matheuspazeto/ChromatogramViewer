library(shiny)
library(bslib)
library(ggplot2)
library(plotly)
library(glue)
library(chromatographR)
library(chromConverter)
library(tidyr)
library(dplyr)
source('R/import_files.R')
source('R/extract_data.R')
source('R/build_master_df.R')
source('R/apply_voffset.R')
source('R/plot_chrom.R')
options(shiny.maxRequestSize = 30 * 1024^2)

ui <- fluidPage(
  title = 'Chromatogram Viewer',
  sidebarLayout(
    sidebarPanel(
      fileInput(
        inputId = 'upload_file',
        label = 'Drag and Drop your files here',
        multiple = TRUE,
        accept = c('.txt')
      ),
      selectizeInput(
        inputId = 'wavelength_input',
        label = 'Input Wavelenghts',
        choices = seq(200, 800),
        multiple = TRUE
        ),
      sliderInput(
        'voffset', 'Vertical Offset',
        min = 0, max = 10, value = 0
        ),
      checkboxInput(
        inputId = 'wloffset_slider',
        label = 'Wavelength Offset Slider',
        value = FALSE
      ),
      conditionalPanel(
        condition = "input.wloffset_slider == true",
        sliderInput(
          inputId = 'wloffset',
          label = 'Wavelength Offset',
          min = 0, max = 10, value = 0
        )
      )
    ),
    mainPanel(
      plotlyOutput('file_content')
    )
  )
)

server <- function(input, output) {
  
  imported_files <- reactive({
    req(input$upload_file)
    
    import_files(
      input$upload_file$datapath,
      input$upload_file$name
    )
  })
  
  master_df <- reactive({
    req(imported_files(), input$wavelength_input)
    
    build_master_df(
      imported_files(),
      input$wavelength_input
    )
  })
  
  shifted_df <- reactive({
    req(master_df(), input$voffset)
    
    apply_voffset(
      master_df(),
      input$voffset
    )
  })
  
  wlshifted_df <- reactive({
    
    apply_wloffset(
      shifted_df(),
      input$wloffset
    )
  })
  
  output$file_content <- renderPlotly({
    if (input$wloffset == FALSE){
      plot_chrom(shifted_df())
    } else{
      plot_chrom(wlshifted_df())
    }
  })
}

shinyApp(ui, server)