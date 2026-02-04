START TRANSACTION;

DROP TABLE IF EXISTS player_games;
DROP TABLE IF EXISTS games;
DROP TABLE IF EXISTS players;

-- Create Player Table
CREATE TABLE players (
    player_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    perfect_games INT DEFAULT 0,
    average_game_completion DECIMAL(5, 2) DEFAULT 0.00,
    account_level INT DEFAULT 1
);

-- Create Games Table
CREATE TABLE games (
    game_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    developer VARCHAR(100) NOT NULL,
    release_date DATE,
    price DECIMAL(6, 2) NOT NULL,
    rating VARCHAR(10)
);

-- Create Player_Games Table
CREATE TABLE player_games (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    game_id INT NOT NULL,
    purchase_date DATE NOT NULL,
    playtime_hours INT DEFAULT 0,
    achievement_count INT DEFAULT 0,
    last_played DATE,
    FOREIGN KEY (player_id) REFERENCES players(player_id),
    FOREIGN KEY (game_id) REFERENCES games(game_id)
);

INSERT INTO players (username, email, perfect_games, average_game_completion, account_level)
VALUES
('permanity', 'permanity@gmail.com', 8, 31.00, 29),
('xXDragonSlayerXx', 'dragonslayer@gmail.com', 3, 5.00, 8),
('PixieGirl420', 'justapixie@gmail.com', 1, 0.10, 2),
('JondisCena1234', 'youcantseethis@yahoo.com', 20, 20.00, 50),
('noobpwner69', 'noobpwner69@gmail.com', 0, 3.00, 130);

INSERT INTO games (title, genre, developer, release_date, price, rating) 
VALUES
('Verho - Curse of Faces', 'Dark-Fantasy', 'Kasur Games', '2023-10-15', 19.99, '10'),
('The Spell Brigade', 'Bullet Hell', 'Bolt Blaster Games', '2023-08-20', 9.99, '9'),
('Bloons Tower Defense 6', 'Tower Defense', 'Ninja Kiwi', '2018-06-13', 13.99, '8'),
('Risk of Rain 2', 'Action Roguelike', 'Hopoo Games', '2020-08-11', 24.99, '8'),
('Crypt of the Necrodancer', 'Rhythm', 'Brace Yourself Games', '2015-04-23', 14.99, '7'),
('Lords of the Fallen', 'Souls-Like', 'CI Games', '2023-10-13', 29.99, '8');

INSERT INTO player_games (player_id, game_id, purchase_date, playtime_hours, achievement_count, last_played)
VALUES
(1, 1, '2023-11-01', 100, 99, '2024-01-01'),
(1, 2, '2023-09-15', 200, 30, '2024-01-02'),
(1, 3, '2021-07-10', 300, 45, '2024-01-03'),
(2, 3, '2022-01-20', 50, 10, '2023-12-15'),
(2, 4, '2021-05-10', 80, 20, '2023-11-20'),
(3, 1, '2023-07-01', 15, 5, '2023-12-10'),
(4, 5, '2020-06-15', 250, 100, '2024-01-05'),
(4, 6, '2023-11-01', 180, 75, '2024-01-10'),
(5, 3, '2019-08-20', 400, 80, '2024-01-08');

COMMIT;

SELECT 'Players Table:' AS '';
SELECT * FROM players;

SELECT 'Games Table:' AS '';
SELECT * FROM games;

SELECT 'Player Games Table:' AS '';
SELECT * FROM player_games;

SELECT 'Players Games Libraries:' AS '';
SELECT 
    p.username,
    p.perfect_games,
    p.average_game_completion,
    p.account_level,
    g.title,
    g.genre,
    pg.playtime_hours,
    pg.achievement_count,
    pg.last_played
FROM players p
JOIN player_games pg ON p.player_id = pg.player_id
JOIN games g ON pg.game_id = g.game_id
ORDER BY p.username DESC;

SELECT 'Most Popular Games:' AS '';
SELECT 
    g.title,
    g.genre,
    g.developer,
    COUNT(pg.id) AS total_owners,
    AVG(pg.playtime_hours) AS avg_playtime
FROM games g
LEFT JOIN player_games pg ON g.game_id = pg.game_id
GROUP BY g.game_id, g.title, g.genre, g.developer
ORDER BY total_owners DESC, avg_playtime DESC;