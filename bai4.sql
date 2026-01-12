DELIMITER $$

CREATE PROCEDURE CreatePostWithValidation (
    IN  p_user_id INT,
    IN  p_content TEXT,
    OUT result_message VARCHAR(255)
)
BEGIN
    IF p_content IS NULL OR CHAR_LENGTH(TRIM(p_content)) < 5 THEN
        SET result_message = 'Nội dung quá ngắn';
    ELSE
        INSERT INTO posts(user_id, content, created_at)
        VALUES (p_user_id, p_content, NOW());

        SET result_message = 'Thêm bài viết thành công';
    END IF;
END$$

DELIMITER ;

SELECT post_id, user_id, content, created_at
FROM posts
WHERE user_id = 5
ORDER BY created_at DESC;


SET @msg = '';
CALL CreatePostWithValidation(5, 'Hi', @msg);
CALL CreatePostWithValidation(5, 'Bài viết đầu tiên của tôi', @msg);
SELECT @msg AS result;
