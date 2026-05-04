CREATE DATABASE LoseItNew;
USE LoseItNew;

CREATE TABLE Users (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    Username VARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    IsAdmin BOOLEAN DEFAULT FALSE
);

CREATE TABLE Profiles (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    UserId INT NOT NULL UNIQUE,
    Weight DOUBLE,
    Height INT,
    Gender VARCHAR(10),
    Age INT,
    FOREIGN KEY (UserId) REFERENCES Users(Id) ON DELETE CASCADE
);

CREATE TABLE Products (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Description TEXT,
    Calories DOUBLE NOT NULL,
    Protein DOUBLE NOT NULL,
    Fat DOUBLE NOT NULL,
    Carbs DOUBLE NOT NULL,
    IsApproved BOOLEAN DEFAULT FALSE,
    AddedByUserId INT NULL,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AddedByUserId) REFERENCES Users(Id) ON DELETE SET NULL
);

CREATE TABLE FoodEntries (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    UserId INT NOT NULL,
    Date DATE NOT NULL,
    MealType VARCHAR(20) NOT NULL,
    ProductId INT NOT NULL,
    Quantity DOUBLE NOT NULL,
    Calories DOUBLE NOT NULL,
    Protein DOUBLE NOT NULL,
    Fat DOUBLE NOT NULL,
    Carbs DOUBLE NOT NULL,
    FOREIGN KEY (UserId) REFERENCES Users(Id) ON DELETE CASCADE,
    FOREIGN KEY (ProductId) REFERENCES Products(Id) ON DELETE CASCADE
);

CREATE TABLE Exercises (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    CaloriesPerMinute DOUBLE NOT NULL,
    IsApproved BOOLEAN DEFAULT FALSE,
    AddedByUserId INT NULL,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AddedByUserId) REFERENCES Users(Id) ON DELETE SET NULL
);

CREATE TABLE ExerciseEntries (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    UserId INT NOT NULL,
    Date DATE NOT NULL,
    ExerciseId INT NOT NULL,
    DurationMinutes INT NOT NULL,
    CaloriesBurned DOUBLE NOT NULL,
    FOREIGN KEY (UserId) REFERENCES Users(Id) ON DELETE CASCADE,
    FOREIGN KEY (ExerciseId) REFERENCES Exercises(Id) ON DELETE CASCADE
);


INSERT INTO Users (Username, PasswordHash, IsAdmin) VALUES 
('admin', 'admin', 1),
('user', 'user', 0);

INSERT INTO Profiles (UserId, Weight, Height, Gender, Age) VALUES 
(2, 75, 180, 'Мужской', 25);

INSERT INTO Products (Name, Description, Calories, Protein, Fat, Carbs, IsApproved, CreatedAt) VALUES
('Овсянка', 'Овсяные хлопья, богатые клетчаткой', 342, 12.3, 6.1, 59.5, 1, NOW()),
('Гречка', 'Вареная гречневая крупа', 110, 4.2, 1.1, 23, 1, NOW()),
('Рис белый', 'Вареный белый рис', 333, 7, 1, 74, 1, NOW()),
('Рис бурый', 'Нешлифованный бурый рис', 370, 7.5, 2.5, 75, 1, NOW()),
('Макароны', 'Макароны из твердых сортов пшеницы', 350, 12, 1.5, 70, 1, NOW()),
('Перловка', 'Перловая крупа', 320, 9, 1, 70, 1, NOW()),
('Пшено', 'Пшённая крупа', 340, 11, 3, 68, 1, NOW()),
('Кукурузная каша', 'Кукурузная крупа', 330, 8, 1.5, 71, 1, NOW()),
('Манка', 'Манная крупа', 330, 10, 1, 70, 1, NOW()),
('Киноа', 'Киноа вареная', 120, 4.4, 1.9, 21, 1, NOW()),
('Куриная грудка', 'Отварная куриная грудка без кожи', 113, 23.6, 1.9, 0.4, 1, NOW()),
('Куриное бедро', 'Куриное бедро без кожи', 180, 20, 11, 0, 1, NOW()),
('Куриное филе', 'Куриное филе запеченное', 110, 23, 1.5, 0, 1, NOW()),
('Говядина', 'Отварная говядина', 250, 25, 16, 0, 1, NOW()),
('Свинина', 'Отварная свинина', 320, 20, 26, 0, 1, NOW()),
('Индейка', 'Филе индейки', 135, 25, 3, 0, 1, NOW()),
('Кролик', 'Мясо кролика', 156, 21, 8, 0, 1, NOW()),
('Печень говяжья', 'Печень говяжья тушеная', 125, 20, 4, 4, 1, NOW()),
('Семга', 'Семга запеченная', 208, 20, 13, 0, 1, NOW()),
('Форель', 'Форель запеченная', 150, 20, 7, 0, 1, NOW()),
('Тунец', 'Тунец в собственном соку', 116, 25, 1, 0, 1, NOW()),
('Минтай', 'Минтай отварной', 72, 16, 1, 0, 1, NOW()),
('Треска', 'Треска отварная', 69, 16, 0.6, 0, 1, NOW()),
('Сельдь', 'Сельдь соленая', 250, 17, 20, 0, 1, NOW()),
('Горбуша', 'Горбуша запеченная', 140, 20, 6, 0, 1, NOW()),
('Яйцо куриное', 'Вареное куриное яйцо', 155, 12.6, 10.6, 0.8, 1, NOW()),
('Яйцо перепелиное', 'Перепелиное яйцо', 168, 13, 11, 0.5, 1, NOW()),
('Молоко 1.5%', 'Пастеризованное молоко', 44, 3, 1.5, 4.7, 1, NOW()),
('Молоко 2.5%', 'Пастеризованное молоко', 52, 3, 2.5, 4.7, 1, NOW()),
('Молоко 3.2%', 'Пастеризованное молоко', 60, 3, 3.2, 4.7, 1, NOW()),
('Кефир 1%', 'Кефир нежирный', 38, 3, 1, 4, 1, NOW()),
('Кефир 2.5%', 'Кефир средней жирности', 50, 3, 2.5, 4, 1, NOW()),
('Ряженка', 'Ряженка 4%', 67, 3, 4, 4.5, 1, NOW()),
('Сметана 15%', 'Сметана 15% жирности', 158, 2.5, 15, 3, 1, NOW()),
('Сметана 20%', 'Сметана 20% жирности', 206, 2.5, 20, 3, 1, NOW()),
('Творог 0%', 'Обезжиренный творог', 71, 16, 0, 3, 1, NOW()),
('Творог 5%', 'Нежирный творог 5% жирности', 121, 15, 5, 3, 1, NOW()),
('Творог 9%', 'Творог 9% жирности', 159, 16, 9, 3, 1, NOW()),
('Сыр Российский', 'Сыр 50% жирности', 364, 24, 29, 0.5, 1, NOW()),
('Сыр Пармезан', 'Сыр Пармезан', 431, 38, 29, 4, 1, NOW()),
('Сыр Моцарелла', 'Сыр Моцарелла', 280, 28, 17, 3, 1, NOW()),
('Сыр Сулугуни', 'Сыр Сулугуни', 290, 20, 22, 0, 1, NOW()),
('Сыр Фета', 'Сыр Фета', 264, 14, 21, 4, 1, NOW()),
('Картофель', 'Отварной картофель', 82, 2, 0.1, 19, 1, NOW()),
('Морковь', 'Сырая морковь', 41, 0.9, 0.2, 10, 1, NOW()),
('Свекла', 'Вареная свекла', 44, 1.7, 0.1, 10, 1, NOW()),
('Капуста белокочанная', 'Свежая капуста', 25, 1.3, 0.1, 5, 1, NOW()),
('Цветная капуста', 'Вареная цветная капуста', 25, 2, 0.2, 4, 1, NOW()),
('Брокколи', 'Вареная брокколи', 35, 2.8, 0.4, 6.5, 1, NOW()),
('Огурец', 'Свежий огурец', 15, 0.8, 0.1, 3, 1, NOW()),
('Помидор', 'Свежий помидор', 18, 0.9, 0.2, 4, 1, NOW()),
('Перец болгарский', 'Сладкий перец', 27, 1, 0.2, 5.5, 1, NOW()),
('Кабачок', 'Тушеный кабачок', 17, 1.2, 0.3, 3, 1, NOW()),
('Баклажан', 'Тушеный баклажан', 25, 1, 0.1, 5, 1, NOW()),
('Лук репчатый', 'Репчатый лук', 40, 1.1, 0.1, 9, 1, NOW()),
('Яблоко', 'Свежее яблоко', 52, 0.3, 0.2, 14, 1, NOW()),
('Груша', 'Свежая груша', 57, 0.4, 0.2, 15, 1, NOW()),
('Банан', 'Свежий банан', 89, 1.1, 0.3, 22.8, 1, NOW()),
('Апельсин', 'Свежий апельсин', 47, 0.9, 0.1, 12, 1, NOW()),
('Мандарин', 'Свежий мандарин', 53, 0.8, 0.2, 13, 1, NOW()),
('Киви', 'Свежий киви', 61, 1.1, 0.5, 14.5, 1, NOW()),
('Виноград', 'Свежий виноград', 69, 0.6, 0.2, 17, 1, NOW()),
('Арбуз', 'Свежий арбуз', 30, 0.6, 0.1, 7.5, 1, NOW()),
('Дыня', 'Свежая дыня', 34, 0.8, 0.2, 8, 1, NOW()),
('Клубника', 'Свежая клубника', 32, 0.7, 0.3, 7.5, 1, NOW()),
('Грецкие орехи', 'Грецкие орехи', 654, 15, 65, 14, 1, NOW()),
('Миндаль', 'Миндаль сырой', 579, 21, 50, 21, 1, NOW()),
('Фундук', 'Фундук сырой', 628, 15, 61, 17, 1, NOW()),
('Кешью', 'Кешью сырой', 553, 18, 44, 30, 1, NOW()),
('Изюм', 'Изюм', 299, 3, 0.5, 79, 1, NOW());

INSERT INTO Exercises (Name, CaloriesPerMinute, IsApproved, CreatedAt) VALUES
('Бег', 10, 1, NOW()),
('Бег трусцой', 8, 1, NOW()),
('Спринт', 15, 1, NOW()),
('Ходьба', 5, 1, NOW()),
('Быстрая ходьба', 6.5, 1, NOW()),
('Скандинавская ходьба', 5.5, 1, NOW()),
('Велосипед', 7, 1, NOW()),
('Велотренажер', 7.5, 1, NOW()),
('Эллиптический тренажер', 9, 1, NOW()),
('Плавание', 11, 1, NOW()),
('Плавание кроль', 12, 1, NOW()),
('Плавание брасс', 10, 1, NOW()),
('Приседания', 8, 1, NOW()),
('Приседания с весом', 10, 1, NOW()),
('Отжимания', 9, 1, NOW()),
('Отжимания на брусьях', 10, 1, NOW()),
('Подтягивания', 11, 1, NOW()),
('Становая тяга', 9, 1, NOW()),
('Жим лежа', 8, 1, NOW()),
('Жим гантелей сидя', 7, 1, NOW()),
('Бёрпи', 12, 1, NOW()),
('Выпады', 8, 1, NOW()),
('Скакалка', 12, 1, NOW()),
('Боксирование с тенью', 9, 1, NOW()),
('Бег на месте', 7, 1, NOW()),
('Прыжки', 8, 1, NOW()),
('Бег по лестнице', 11, 1, NOW()),
('Йога', 4, 1, NOW()),
('Стретчинг', 3, 1, NOW()),
('Пилатес', 4.5, 1, NOW());
