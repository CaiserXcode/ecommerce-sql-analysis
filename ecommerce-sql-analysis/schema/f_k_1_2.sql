use user_sql;
alter table order_items
add constraint f_key1 FOREIGN KEY (order_id) REFERENCES orders(order_id),
add constraint f_key2 FOREIGN KEY (product_id) REFERENCES products(product_id);	