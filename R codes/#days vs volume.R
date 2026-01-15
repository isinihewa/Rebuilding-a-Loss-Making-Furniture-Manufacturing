# Load necessary libraries
library(ggplot2)
library(dplyr)
library(tidyr)

# Define model parameters from the table
models_data <- list(
  Model_A = list(
    Machine = list(E_v = 185, E_c = 7000),
    Assembling = list(E_v = 185, E_c = 7000),
    Finishing = list(E_v = 185, E_c = 12700)
  ),
  Model_B = list(
    Machine = list(E_v = 78, E_c = 3000),
    Assembling = list(E_v = 78, E_c = 5000),
    Finishing = list(E_v = 78, E_c = 4500)
  ),
  Model_C = list(
    Machine = list(E_v = 56, E_c = 4500),
    Assembling = list(E_v = 56, E_c = 4000),
    Finishing = list(E_v = 56, E_c = 3500)
  )
)

# Salaries to compare
R_values <- c(20000, 50000)

# Calculate slope function
calculate_slope <- function(E_v, E_c, R) {
  return((E_v / (20 * E_c)) * R)
}

# Create data frame for plotting
days <- 0:30
plot_data <- data.frame()

# Generate data for all models, categories, and salaries
for (model_name in names(models_data)) {
  model <- models_data[[model_name]]
  
  for (R in R_values) {
    # Calculate for each cost category
    for (category_name in c("Machine", "Assembling", "Finishing")) {
      cat_data <- model[[category_name]]
      m <- calculate_slope(cat_data$E_v, cat_data$E_c, R)
      volume <- m * days
      
      plot_data <- rbind(plot_data,
                         data.frame(
                           Model = model_name,
                           Category = paste(category_name, "Cost"),
                           Salary = paste("R =", format(R, big.mark = ",")),
                           Days = days,
                           Volume = volume,
                           Slope = round(m, 3)
                         ))
    }
  }
}

# Print slopes for reference
cat("SLOPES (Volume per day in dm³):\n")
cat("===============================\n\n")

for (model_name in names(models_data)) {
  cat(model_name, ":\n")
  model <- models_data[[model_name]]
  
  for (category_name in c("Machine", "Assembling", "Finishing")) {
    cat_data <- model[[category_name]]
    cat("  ", category_name, "Cost:\n")
    for (R in R_values) {
      m <- calculate_slope(cat_data$E_v, cat_data$E_c, R)
      cat("    R = ", format(R, big.mark = ","), ": ", round(m, 3), " dm³/day\n", sep = "")
    }
    cat("\n")
  }
  cat("\n")
}

# Define distinct colors for salary groups
salary_colors <- c("R = 20,000" = "#2E86AB",  # Teal blue
                   "R = 50,000" = "#A23B72")  # Magenta

salary_linetypes <- c("R = 20,000" = "solid",
                      "R = 50,000" = "dashed")

# Create the plot with facets for models and categories
p <- ggplot(plot_data, aes(x = Days, y = Volume, color = Salary, linetype = Salary)) +
  geom_line(size = 1.1) +
  facet_grid(Model ~ Category, scales = "free_y") +
  labs(
    title = "Total Volume vs Days: Comparison Across Models and Cost Categories",
    x = "Number of Days",
    y = "Total Volume (dm³)",
    color = "Salary Level",
    linetype = "Salary Level"
  ) +
  scale_color_manual(values = salary_colors) +
  scale_linetype_manual(values = salary_linetypes) +
  theme_minimal(base_size = 11) +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold", size = 14),
    legend.position = "bottom",
    legend.box = "horizontal",
    legend.title = element_text(face = "bold"),
    panel.grid.major = element_line(color = "gray90"),
    panel.grid.minor = element_line(color = "gray95"),
    strip.background = element_rect(fill = "#F5F5F5", color = "gray70"),
    strip.text = element_text(face = "bold", size = 10),
    axis.title = element_text(face = "bold"),
    plot.margin = margin(15, 15, 15, 15)
  ) +
  # Add subtle equation annotations
  geom_text(data = plot_data %>% 
              filter(Days == 20) %>%
              group_by(Model, Category, Salary) %>%
              slice(1),
            aes(label = paste("m =", Slope)),
            hjust = 0.5, vjust = -0.5, 
            size = 2.8, 
            color = "black",
            show.legend = FALSE)

# Display the plot
print(p)

# Alternative: Create separate plots for each model (3 separate plots)
for (model_name in names(models_data)) {
  model_data <- subset(plot_data, Model == model_name)
  
  p_model <- ggplot(model_data, aes(x = Days, y = Volume, color = Salary, linetype = Salary)) +
    geom_line(size = 1.2) +
    facet_wrap(~ Category, scales = "free_y", ncol = 3) +
    labs(
      title = paste(model_name, ": Total Volume vs Days"),
      x = "Number of Days",
      y = "Total Volume (dm³)",
      color = "Salary Level",
      linetype = "Salary Level"
    ) +
    scale_color_manual(values = salary_colors) +
    scale_linetype_manual(values = salary_linetypes) +
    theme_minimal(base_size = 12) +
    theme(
      plot.title = element_text(hjust = 0.5, face = "bold", color = "#2C3E50"),
      legend.position = "bottom",
      panel.grid.major = element_line(color = "gray90"),
      panel.grid.minor = element_line(color = "gray95"),
      strip.background = element_rect(fill = "#E8F4F8", color = "gray"),
      strip.text = element_text(face = "bold", color = "#2C3E50"),
      axis.title = element_text(face = "bold")
    ) +
    geom_text(data = model_data %>% 
                filter(Days == 15) %>%
                group_by(Category, Salary) %>%
                slice(1),
              aes(label = paste("y =", Slope, "× x")),
              hjust = 0.5, vjust = -0.5, size = 3.2, 
              color = "darkgreen", show.legend = FALSE)
  
  print(p_model)
}

# Optional: Summary statistics table
summary_table <- plot_data %>%
  filter(Days == 30) %>%
  group_by(Model, Category, Salary) %>%
  summarise(
    Final_Volume = round(Volume, 1),
    Slope = first(Slope),
    .groups = 'drop'
  )

cat("\nSUMMARY TABLE (Volume after 30 days):\n")
cat("=====================================\n")
print(as.data.frame(summary_table))
