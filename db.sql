DROP TABLE IF EXISTS article_category;
DROP TABLE IF EXISTS articles;
DROP TABLE IF EXISTS categories;


CREATE TABLE categories (
                            id INT AUTO_INCREMENT PRIMARY KEY,
                            name VARCHAR(255),
                            description TEXT
);


CREATE TABLE articles (
                          id INT AUTO_INCREMENT PRIMARY KEY,
                          title VARCHAR(255),
                          description TEXT,
                          content TEXT,
                          image VARCHAR(255),
                          views INT DEFAULT 0,
                          created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE article_category (
                                  article_id INT,
                                  category_id INT,
                                  PRIMARY KEY(article_id, category_id)
);


INSERT INTO categories (name, description) VALUES
('Technology', 'Новости технологий и разработки'),
('Lifestyle', 'Жизнь, привычки и развитие'),
('Business', 'Бизнес и финансы'),
('Travel', 'Путешествия и мир');


INSERT INTO articles (title, description, content, image, views, created_at) VALUES

-- TECH (10)
('AI меняет мир', 'Как AI влияет на жизнь',
 'Искусственный интеллект уже сейчас меняет индустрии. Компании внедряют автоматизацию, а разработчики используют нейросети для создания новых продуктов.', 'https://picsum.photos/400/300?1', 12, NOW()),

('Будущее веба', 'Тренды разработки',
 'Веб развивается: React, Vue, backend API, микросервисы. Важно следить за трендами и изучать новые инструменты.', 'https://picsum.photos/400/300?2', 5, NOW()),

('Почему PHP жив', 'Разбор PHP',
 'PHP до сих пор используется в огромном количестве проектов благодаря простоте и экосистеме.', 'https://picsum.photos/400/300?3', 8, NOW()),

('Docker для новичков', 'Контейнеризация',
 'Docker позволяет легко запускать проекты в изолированной среде.', 'https://picsum.photos/400/300?4', 9, NOW()),

('Git и команды', 'Основы Git',
 'Git — важнейший инструмент разработчика.', 'https://picsum.photos/400/300?5', 4, NOW()),

('REST API', 'Что это такое',
 'REST API — стандарт взаимодействия сервисов.', 'https://picsum.photos/400/300?6', 6, NOW()),

('MVC архитектура', 'Как работает',
 'MVC помогает структурировать код.', 'https://picsum.photos/400/300?7', 3, NOW()),

('Безопасность', 'Основы',
 'SQL injection, XSS — важно защищаться.', 'https://picsum.photos/400/300?8', 11, NOW()),

('Backend vs Frontend', 'Разница',
 'Frontend отвечает за UI, backend за логику.', 'https://picsum.photos/400/300?9', 7, NOW()),

('Что учить в 2026', 'Путь разработчика',
 'Нужно учить базы, алгоритмы и практику.', 'https://picsum.photos/400/300?10', 13, NOW()),

-- LIFE (8)
('Продуктивность', 'Как быть эффективным',
 'Важно правильно расставлять приоритеты.', 'https://picsum.photos/400/300?11', 15, NOW()),

('Утренние привычки', 'Успешные люди',
 'Ранний подъем помогает настроиться.', 'https://picsum.photos/400/300?12', 7, NOW()),

('Баланс жизни', 'Work-life',
 'Баланс помогает избежать выгорания.', 'https://picsum.photos/400/300?13', 10, NOW()),

('Спорт', 'Почему важен',
 'Физическая активность улучшает мозг.', 'https://picsum.photos/400/300?14', 5, NOW()),

('Сон', 'Качество сна',
 'Хороший сон = продуктивность.', 'https://picsum.photos/400/300?15', 8, NOW()),

('Привычки', 'Как формировать',
 'Повторение формирует привычки.', 'https://picsum.photos/400/300?16', 6, NOW()),

('Мотивация', 'Как не сдаваться',
 'Важно не бросать начатое.', 'https://picsum.photos/400/300?17', 9, NOW()),

('Фокус', 'Концентрация',
 'Убирай отвлекающие факторы.', 'https://picsum.photos/400/300?18', 4, NOW()),

-- BUSINESS (6)
('Стартап', 'Как начать',
 'Идея + команда = стартап.', 'https://picsum.photos/400/300?19', 6, NOW()),

('Финансы', 'Управление',
 'Важно вести бюджет.', 'https://picsum.photos/400/300?20', 11, NOW()),

('Удаленка', 'Работа из дома',
 'Свобода и ответственность.', 'https://picsum.photos/400/300?21', 9, NOW()),

('Маркетинг', 'Продвижение',
 'Реклама важна для бизнеса.', 'https://picsum.photos/400/300?22', 3, NOW()),

('Инвестиции', 'Основы',
 'Деньги должны работать.', 'https://picsum.photos/400/300?23', 7, NOW()),

('Команда', 'Работа в команде',
 'Команда решает всё.', 'https://picsum.photos/400/300?24', 5, NOW()),

-- TRAVEL (6)
('Европа', 'Путешествия',
 'Европа — популярное направление.', 'https://picsum.photos/400/300?25', 4, NOW()),

('Бюджет', 'Как экономить',
 'Путешествовать можно дешево.', 'https://picsum.photos/400/300?26', 13, NOW()),

('Топ мест', 'Лучшие страны',
 'Мир огромен.', 'https://picsum.photos/400/300?27', 16, NOW()),

('Азия', 'Культура',
 'Азия уникальна.', 'https://picsum.photos/400/300?28', 6, NOW()),

('Америка', 'Путешествия',
 'США — популярное направление.', 'https://picsum.photos/400/300?29', 8, NOW()),

('Африка', 'Экзотика',
 'Африка удивляет.', 'https://picsum.photos/400/300?30', 5, NOW());


INSERT INTO article_category VALUES
-- tech
(1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),

-- life
(11,2),(12,2),(13,2),(14,2),(15,2),(16,2),(17,2),(18,2),

-- business
(19,3),(20,3),(21,3),(22,3),(23,3),(24,3),

-- travel
(25,4),(26,4),(27,4),(28,4),(29,4),(30,4);