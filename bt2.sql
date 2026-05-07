use rikkeiclinicdb;
drop procedure if exists addinventory;
delimiter //
create procedure addinventory(in p_item_id int, in p_quantity int)
begin
    if p_quantity > 0 then
        update inventory
        set stock_quantity = stock_quantity + p_quantity
        where item_id = p_item_id;
    end if;
end //
delimiter ;
call addinventory(10, -200);
call addinventory(10, 200);
select item_id, stock_quantity
from inventory
where item_id = 10;