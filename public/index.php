<?php

require dirname(__DIR__) . '/vendor/autoload.php';

require dirname(__DIR__) . '/app/core/DB.php';
require dirname(__DIR__) . '/app/core/Router.php';

require dirname(__DIR__) . '/app/models/Category.php';
require dirname(__DIR__) . '/app/models/Article.php';

require dirname(__DIR__) . '/app/controllers/HomeController.php';
require dirname(__DIR__) . '/app/controllers/CategoryController.php';
require dirname(__DIR__) . '/app/controllers/ArticleController.php';

Router::route($_SERVER['REQUEST_URI']);