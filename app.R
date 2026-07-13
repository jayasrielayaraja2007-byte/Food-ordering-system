library(shiny)
ui <- fluidPage(
 titlePanel(" Online Food Ordering System"),
  sidebarLayout(
    sidebarPanel(
  textInput("name", "Customer Name"),
      selectInput("food", "Select Food",
                  choices = c("Pizza" = 250,
                             "Burger" = 150,
                              "Fried Rice" = 180,
                          "Biryani" = 220,                            "Sandwich" = 120)),
      numericInput("qty", "Quantity", 1, min = 1),
      actionButton("order", "Place Order")
    ),
    mainPanel(
      h3("Order Summary"),  verbatimTextOutput("summary")
    )
  )
)
server <- function(input, output) {
 observeEvent(input$order, {
    price <- as.numeric(input$food)
    total <- price * input$qty
    output$summary <- renderText({
      paste(
        "Customer Name :", input$name,
        "\nFood Item :", names(which(c(250,150,180,220,120) == price)),
        "\nPrice :", price,
        "\nQuantity :", input$qty,
        "\n----------------------",
        "\nTotal Amount : Rs.", total,
        "\n\nOrder Placed Successfully!"
      )
    })
  })
}
