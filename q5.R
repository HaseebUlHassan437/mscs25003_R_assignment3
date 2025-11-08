# task 5: Display the payment amount, payment date, and the staff member who processed each payment.



payment <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/payment.csv")

staff <- fread("C:/Users/hasee/Desktop/MSCS/1st Semester/Tools and technologies for DataScience/assignments/assignment3/staff.csv")


result_join <- staff[payment, on = .(staff_id), nomatch = 0]
result_join[, Name := paste(first_name, last_name)]
result_join <- result_join[order(payment_id)]

result_join[, .(Name, amount,payment_date), ]