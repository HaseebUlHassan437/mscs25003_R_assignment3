# question 7:plot any graph of your choice:
# Load libraries
library(data.table)
library(ggplot2)

# Suppose we already have a 'film' data.table loaded
# Example: Count of films by rating
film_count <- film[, .N, by = rating]

# Plot: Bar chart of number of films by rating
ggplot(film_count, aes(x = rating, y = N, fill = rating)) +
  geom_bar(stat = "identity") +
  labs(title = "Number of Films by Rating",
       x = "Film Rating",
       y = "Number of Films") +
  theme_minimal()
