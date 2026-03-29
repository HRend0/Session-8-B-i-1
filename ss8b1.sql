create schema ss8b1;
create table ss8b1.order_detail (
id serial primary key,
order_id int,
product_name varchar(100),
quantity int,
unit_price numeric
);

insert into ss8b1.order_detail (order_id, product_name, quantity, unit_price) values
(101, 'máy tính xách tay', 1, 15000000),
(101, 'chuột không dây', 2, 250000),
(102, 'bàn phím cơ', 1, 1200000),
(101, 'tấm lót chuột', 1, 50000);

create or replace procedure ss8b1.calculate_order_total(
order_id_input int, 
out total numeric
)
language plpgsql
as $$
begin
select sum(quantity * unit_price) 
into total
from ss8b1.order_detail
where order_id = order_id_input;
if total is null then
total := 0;
end if;
end;
$$;
do $$
declare
result_total numeric;
begin
call ss8b1.calculate_order_total(101, result_total);
raise notice 'tổng giá trị của đơn hàng 101 là: %', result_total;
end $$;