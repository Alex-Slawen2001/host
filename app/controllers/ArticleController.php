<?php
use Smarty\Smarty;

class ArticleController {

    public function show($id) {

        $smarty = new Smarty();

        $smarty->setTemplateDir(__DIR__ . '/../../templates/');
        $smarty->setCompileDir(__DIR__ . '/../../templates_c/');

        Article::incrementViews($id);

        $article = Article::getById($id);
        $related = Article::getRelated($id);

        $smarty->assign(compact('article','related'));
        $smarty->display('article.tpl');
    }
}