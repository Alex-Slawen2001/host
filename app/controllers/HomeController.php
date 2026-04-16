<?php

use Smarty\Smarty;

class HomeController {
    public function index() {

        $smarty = new Smarty();

        $smarty->setTemplateDir('../templates');
        $smarty->setCompileDir('../templates_c');

        $categories = Category::getWithLastArticles();

        $smarty->assign('categories', $categories);
        $smarty->display('home.tpl');
    }
}