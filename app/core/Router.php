<?php

class Router {

    public static function route($url) {

        $url = strtok($url, '?');

        if ($url === '/') {
            (new HomeController())->index();
        }

        elseif (preg_match('#^/category/(\d+)$#', $url, $m)) {
            (new CategoryController())->show($m[1]);
        }

        elseif (preg_match('#^/article/(\d+)$#', $url, $m)) {
            (new ArticleController())->show($m[1]);
        }

        else {
            http_response_code(404);
            echo "Page not found";
        }
    }
}