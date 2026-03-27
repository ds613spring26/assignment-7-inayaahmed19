# Data613 Assignment 7 - Shiny App
# Author: Inaya Ahmed

# Global variables can go here
n <- 200


# Define the UI
ui <- bootstrapPage(
  # Displaying my name at top of app
  h3("Inaya"),
  
  numericInput('n', 'Number of obs', n),
  
  # Plot type selection
  selectInput('plot_type', 'Select Plot Type',
              choices = c('Histogram', 'Boxplot')),
  # Color selection
  conditionalPanel(
    condition = "input.plot_type == Boxplot'",
    selectInput('color', 'Select Boxplot Color',
                choices = c('red', 'green', 'blue', 'gray', 'pink'))
),
  plotOutput('plot')
)


# Define the server code
server <- function(input, output) {
  output$plot <- renderPlot({
    if (input$plot_type == 'Histogram') {
      hist(runif(input$n))
    } else {
      boxplot(runif(input$n), col = input$color)
    }
  })
}

# Return a Shiny app object
shinyApp(ui = ui, server = server)
