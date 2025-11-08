## Task 2:
## Write a query to display the average rental rate of films, grouped by their rating.


library(data.table)

# Load the film table 
film <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/film.csv")


grpbyrating <- film[, .(avg_rental_rate = mean(rental_rate)), by = rating]

grpbyrating