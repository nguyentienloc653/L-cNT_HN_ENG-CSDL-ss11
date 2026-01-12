
delimiter $$
create procedure sp_user(
in p_user_id int
)

begin
	select
	post_id,
    content,
    created_at
from posts
where user_id = p_user_id
order by created_at desc;

end $$

delimiter ;

call sp_user(10);
drop procedure if exists sp_user;

