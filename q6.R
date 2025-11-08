# task 6: list the films which are not rented?
library(data.table)

inventory <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/inventory.csv")
rental <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/rental.csv")
film <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/film.csv")

setDT(rental)
setDT(film)
setDT(inventory)


# Correct approach - using merge for clarity
join_film_inventory <- merge(film, inventory, by = "film_id", all.x = TRUE)
join1_with_rental <- merge(join_film_inventory, rental, by = "inventory_id", all.x = TRUE)
not_rented <- (join1_with_rental[is.na(rental_id), .(film_id, NotRentedFilms = title)])
not_rented