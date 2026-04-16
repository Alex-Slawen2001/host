<?php

class Article {

    public static function getByCategory($catId, $sort, $limit, $offset) {

        $order = ($sort === 'views') ? 'a.views DESC' : 'a.created_at DESC';

        $stmt = DB::getConnection()->prepare("
            SELECT a.*
            FROM articles a
            JOIN article_category ac ON a.id = ac.article_id
            WHERE ac.category_id = ?
            ORDER BY $order
            LIMIT ? OFFSET ?
        ");

        $stmt->bindValue(1, $catId, PDO::PARAM_INT);
        $stmt->bindValue(2, $limit, PDO::PARAM_INT);
        $stmt->bindValue(3, $offset, PDO::PARAM_INT);

        $stmt->execute();

        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public static function countByCategory($catId) {
        $stmt = DB::getConnection()->prepare("
            SELECT COUNT(DISTINCT a.id)
            FROM articles a
            JOIN article_category ac ON a.id = ac.article_id
            WHERE ac.category_id = ?
        ");
        $stmt->execute([$catId]);
        return $stmt->fetchColumn();
    }

    public static function getById($id) {
        $stmt = DB::getConnection()->prepare("SELECT * FROM articles WHERE id = ?");
        $stmt->execute([$id]);
        return $stmt->fetch(PDO::FETCH_ASSOC);
    }

    public static function incrementViews($id) {
        DB::getConnection()
            ->prepare("UPDATE articles SET views = views + 1 WHERE id = ?")
            ->execute([$id]);
    }

    public static function getRelated($id) {
        $stmt = DB::getConnection()->prepare("
            SELECT DISTINCT a.*
            FROM articles a
            JOIN article_category ac ON a.id = ac.article_id
            WHERE ac.category_id IN (
                SELECT category_id FROM article_category WHERE article_id = ?
            )
            AND a.id != ?
            LIMIT 3
        ");

        $stmt->execute([$id, $id]);

        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
}