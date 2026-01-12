delimiter $$

create procedure CalculatePostLikes ( in p_post_id int, out total_like int)

begin

select count(*)
into total_like
from likes
where post_id = p_post_id;

end $$

delimiter ;

set @likes = 0;
call CalculatePostLikes(101, @likes);
select @likes;
select * from likes;
drop procedure if exists CalculatePostLikes;