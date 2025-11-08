library(data.table)

# Load the film table 
film <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/film.csv")
cntfilm <- film[, .(number_of_films = count(film_id)),by = language_id]

cntfilm
