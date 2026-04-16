<?php

use Smarty\Smarty;

class CategoryController {

    public function show($id) {

        $smarty = new Smarty();

        $smarty->setTemplateDir(__DIR__ . '/../../templates/');
        $smarty->setCompileDir(__DIR__ . '/../../templates_c/');

        $sort = $_GET['sort'] ?? 'date';
        $page = max(1, (int)($_GET['page'] ?? 1));

        $limit = 6;
        $offset = ($page - 1) * $limit;

        $articles = Article::getByCategory($id, $sort, $limit, $offset);
        $total = Article::countByCategory($id);
        $pages = (int)ceil($total / $limit);

        $category = Category::getById($id);

        $smarty->assign(compact('articles','pages','page','category','sort'));
        $smarty->display('category.tpl');
    }
}