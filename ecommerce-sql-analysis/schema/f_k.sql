use user_sql;
alter table orders
add constraint f_key FOREIGN KEY (customer_id) REFERENCES customers(customer_id);