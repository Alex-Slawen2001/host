<?php
require 'app/core/DB.php';

$db = DB::getConnection();

$db->exec("
INSERT INTO categories (name, description)
VALUES ('Tech','Tech news'), ('Life','Lifestyle')
");

$db->exec("
INSERT INTO articles (title, description, content, image)
VALUES
('Post 1','Desc','Content','1.jpg'),
('Post 2','Desc','Content','2.jpg'),
('Post 3','Desc','Content','3.jpg')
");

$db->exec("
INSERT INTO article_category VALUES
(1,1),(2,1),(3,2)
");