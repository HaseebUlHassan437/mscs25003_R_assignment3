## task 4 List the customers’ names and the store they belong to.: 

library(data.table)

# Load the tables
customer <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/customer.csv")
store <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/store.csv")

# Join customer with store
# customer_store <- merge(customer, store, by = "store_id", all.x = TRUE)
# 
# # Select relevant columns (customer name + store id)
# result <- customer_store[, .(first_name, last_name, store_id)]
# 
# # Show result
# result



# Convert to data.tables (if not already)
setDT(customer)
setDT(store)

# Left join: for each customer, bring matching store info
customer_store <- store[customer, on = .(store_id)]

# View selected columns
customer_store[, .(first_name, last_name, store_id)]