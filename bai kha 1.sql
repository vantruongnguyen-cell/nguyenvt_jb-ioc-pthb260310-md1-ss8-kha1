create table order_detail(
	id serial primary key,
	order_id int, 
	product_name varchar(100),
	quantity int,
	unit_price numeric
);
insert into order_detail (order_id, product_name, quantity, unit_price) values
(1, 'Laptop', 1, 1500),
(1, 'Mouse', 2, 25),
(1, 'Keyboard', 1, 75),
(2, 'Phone', 1, 800),
(2, 'Charger', 2, 20),
(3, 'Monitor', 2, 300),
(3, 'HDMI Cable', 3, 15),
(4, 'Tablet', 1, 600),
(4, 'Case', 1, 40),
(5, 'Headphones', 2, 120);

create or replace procedure calculate_order_total(
    in order_id_input int,
    out total numeric
)

language plpgsql
as $$
begin
    select sum(quantity * unit_price)
    into total
    from order_detail
    where order_id = order_id_input;

end;
$$;

do $$
declare
    result numeric;
begin
    call calculate_order_total(1, result);
    raise notice 'Total: %', result;
end;
$$;