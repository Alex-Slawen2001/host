<?php
class DB {
    private static $instance = null;

    public static function getConnection() {
        if (self::$instance === null) {

            $config = require __DIR__ . '/../../config/config.php';

            self::$instance = new PDO(
                "mysql:host={$config['db']['host']};dbname={$config['db']['name']};charset=utf8",
                $config['db']['user'],
                $config['db']['pass']
            );

            self::$instance->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        }

        return self::$instance;
    }
}