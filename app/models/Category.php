<?php
class Category {

    public static function getWithLastArticles() {
        $db = DB::getConnection();


        $categories = $db->query("
            SELECT c.*
            FROM categories c
            WHERE EXISTS (
                SELECT 1 FROM article_category ac
                WHERE ac.category_id = c.id
            )
        ")->fetchAll(PDO::FETCH_ASSOC);

        foreach ($categories as &$cat) {

            $stmt = $db->prepare("
                SELECT a.*
                FROM articles a
                JOIN article_category ac ON a.id = ac.article_id
                WHERE ac.category_id = ?
                ORDER BY a.created_at DESC
                LIMIT 3
            ");

            $stmt->execute([$cat['id']]);
            $cat['articles'] = $stmt->fetchAll(PDO::FETCH_ASSOC);
        }

        return $categories;
    }

    public static function getById($id) {
        $stmt = DB::getConnection()->prepare("SELECT * FROM categories WHERE id = ?");
        $stmt->execute([$id]);
        return $stmt->fetch(PDO::FETCH_ASSOC);
    }
}