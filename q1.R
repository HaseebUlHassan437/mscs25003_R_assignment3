library(data.table)

# Load the film table 
film <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/film.csv")


# Filter films
pg_films <- film[rating == "PG" & rental_duration > 5, .(film_id, title)]


# Show result
pg_films

