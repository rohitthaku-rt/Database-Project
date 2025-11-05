--Name Rohit Thakur
--04/16/2024
--Final Project

USE tempdb;
GO
DROP DATABASE IF EXISTS finalProj;
GO
CREATE DATABASE finalProj;
GO
USE finalProj;
GO

--table for trainer
CREATE TABLE trainer(
    trainerId INT IDENTITY (1,1),
    trainerName VARCHAR(25) NOT NULL,
    CONSTRAINT pk_trainer_trainerId PRIMARY KEY (trainerId)
);

INSERT INTO trainer (trainerName)
VALUES
('Alain'),
('Ash'),
('Brock'),
('Erika'),
('Misty');


--table for pokemon
CREATE TABLE pokemon(
    pokemonId INT IDENTITY (1,1),
    pokemonDexNum CHAR(4) NOT NULL,
    pokemonName VARCHAR(40) NOT NULL UNIQUE,
    pokemonHeightCm SMALLINT CHECK (pokemonHeightCm >= 0 AND pokemonHeightCm <= 2000),
    pokemonWeightKg DECIMAL(6,2) CHECK (pokemonWeightKg >= 0.00 AND pokemonWeightKg <= 2000.00),
    pokemonColor VARCHAR(25),
    pokemonType VARCHAR(20) DEFAULT 'Grass',
    trainerId INT ,
    evolvedFrom INT , 
    CONSTRAINT pk_pokemon_pokemonId PRIMARY KEY (pokemonId),
	CONSTRAINT ck_pokemon_pokemonHeightCm CHECK (pokemonHeightCm >= 0 AND pokemonHeightCm <= 2000),
	CONSTRAINT ck_pokemon_pokemonWeight CHECK (pokemonWeightKg >= 0.00 AND pokemonWeightKg <= 2000.00),
    CONSTRAINT fk_pokemon_trainer FOREIGN KEY (trainerId) REFERENCES trainer(trainerId),
    CONSTRAINT fk_pokemon_pokemon FOREIGN KEY (evolvedFrom) REFERENCES pokemon(pokemonId)
);

INSERT INTO pokemon (pokemonDexNum,pokemonName, pokemonHeightCm, pokemonWeightKg, pokemonColor, pokemonType, trainerId, evolvedFrom)
Values
('0005', 'Charmeleon', 121, 26.77, 'Red', 'Fire', 1, NULL),
('0006', 'Charizard', 182, 98.27, 'Orange', 'Fire', 1, 1),
('0025', 'Pikachu', 53, 14.27, 'Yellow', 'Electric', 2, NULL),
('0044', 'Gloom', 91, 16.37, 'Brown', 'Grass', 3, NULL),
('0045', 'Vileplume', 131, 26.37, 'Pink', 'Grass', 4, 4),
('0074', 'Geodude', 53, 27.77, 'Gray', 'Rock', 3, NULL),
('0095', 'Onix', 891, 217.77, 'Gray', 'Rock', 3, NULL),
('0111', 'Rhyhorn', 111, 122.77, 'Gray', 'Ground', 3, NULL),
('0114', 'Tangela', 111, 42.77, 'Blue', 'Grass', 4, NULL),
('0120', 'Staryu', 91, 42.27, 'Brown', 'Water', 5, NULL),
('0121', 'Starmie', 121, 87.77, 'Silver', 'Water', 5, 10),
('0133', 'Eevee', 42, 14.27, 'Brown', 'Normal', 5, NULL),
('0134', 'Vaporeon', 111, 36.77, 'Blue', 'Water', 5, 12),
('0135', 'Jolteon', 96, 32.27, 'Yellow', 'Electric', 5, 12),
('0136', 'Flareon', 96, 32.77, 'Orange', 'Fire', 5, 12),
('0182', 'Bellossom', 53, 13.57, 'Green', 'Grass', 3, 4),
('0189', 'Jumpluff', 91, 10.77, 'Purple', 'Grass', 4, NULL),
('0196', 'Espeon', 101, 34.27, 'Purple', 'Psychic', 3, 12),
('0197', 'Umbreon', 111, 34.77, 'Black', 'Dark', 3, 12),
('0248', 'Tyranitar', 213, 209.77, 'Green', 'Rock', 1, NULL),
('0376', 'Metagross', 172, 557.77, 'Gray', 'Steel', 1, NULL),
('0461', 'Weavile', 121, 41.77, 'Purple', 'Dark', 1, NULL),
('0470', 'Leafeon', 111, 33.27, 'Green', 'Grass', 2, 12),
('0722', 'Rowlet', 42, 9.27, 'Brown', 'Grass', 2, NULL),
('0726', 'Torracat', 83, 32.77, 'Red', 'Fire', 2, NULL),
('0744', 'Rockruff', 63, 16.97, 'Brown', 'Rock', 2, NULL),
('0745', 'Lycanroc', 91, 32.77, 'Gray', 'Rock', 2, 26);


--table for battle
CREATE TABLE battle(
battleId INT IDENTITY(1,1),
battleName VARCHAR (35) UNIQUE NOT NULL,
CONSTRAINT pk_battle_battleId PRIMARY KEY (battleId)
);

INSERT INTO battle(battleName)
VALUES
('Battle Royal'),
('Full Battle'),
('Sky Battle'),
('Team Battle'),
('Rotaion Battle'),
('Double Battle');


--table for battle Location
CREATE TABLE battleLocation(
battleLocationId INT IDENTITY (1,1),
battleLocationName VARCHAR(40) UNIQUE NOT NULL,
CONSTRAINT pk_battleLocation_battleLocationId PRIMARY KEY (battleLocationId),
);

INSERT INTO battleLocation 
VALUES
('Battle Royal Dome'),
('Mt.Silver'),
('Azure Bat'),
('Summer Camp'),
('Driftveil City'),
('Pokemon Colosseum');


--table for record
CREATE TABLE record(
recordId INT IDENTITY(1, 1),
recordExpPoint INT,
pokemonId INT NOT NULL,
battleId INT NOT NULL,
battleLocationId INT NOT NULL,
CONSTRAINT pk_record_recordId PRIMARY KEY (recordId),
CONSTRAINT fk_record_pokemon FOREIGN KEY(pokemonId) REFERENCES pokemon (pokemonId),
CONSTRAINT fk_record_battle FOREIGN KEY (battleId) REFERENCES battle (battleId),
CONSTRAINT fk_record_battleLocation FOREIGN KEY (battleLocationId) REFERENCES battleLocation (battleLocationId),
CONSTRAINT uq_record_pokemonId_battleId_battleLocationId UNIQUE (pokemonId, battleId, battleLocationId)
);

INSERT INTO record (recordExpPoint, pokemonId, battleId, battleLocationId)
VALUES
(44,2,1,1),
(64,2,2,2),
(79,2,3,3),
(79,2,4,4),
(44,3,2,2),
(84,3,5,5),
(49,3,4,4),
(64,5,4,4),
(49,6,1,1),
(89,6,4,4),
(104,7,6,6),
(89,7,5,5),
(69,7,4,4),
(94,8,6,6),
(89,8,4,4),
(89,9,2,2),
(59,9,5,5),
(84,9,4,4),
(44,10,5,5),
(59,11,6,6),
(54,11,4,4),
(74,17,1,1),
(74,17,6,6),
(39,17,3,3),
(84,20,1,1),
(74,20,2,2),
(39,21,1,1),
(64,21,6,6),
(54,21,4,4),
(44,22,2,2),
(89,22,4,4),
(109,24,3,3),
(79,25,1,1),
(109,25,6,6),
(54,25,2,2),
(99,27,1,1),
(89,27,4,4);

--Query 1
SELECT 
pokemonName AS "Pokemon Name", pokemonType AS "Type", 
ISNULL( battleName, 'NONE') AS "Battle Name", ISNULL(battleLocationName, 'NONE') AS "Battle Location", 
ISNULL (recordExpPoint, 0)AS "Experience Point"
FROM pokemon
LEFT JOIN  record a ON a.pokemonId = pokemon.pokemonId 
LEFT JOIN battle b ON b.battleId = a.battleId
LEFT JOIN battleLocation c ON  c.battleLocationId = a.battleLocationId
WHERE pokemonColor = 'Green'
ORDER BY pokemonName ASC, battleName ASC;

--Query 2
SELECT 
CONCAT(a.pokemonDexNum, '-',  a.pokemonName,'->') AS "Base Pokemon", 
CONCAT(b.pokemonDexNum, '-', b.pokemonName,': ', b.pokemonWeightKg, 'Kg')AS "Evolved Pokemon"
FROM pokemon a JOIN pokemon b ON a.pokemonId = b.evolvedFrom
WHERE a.pokemonWeightKg >= 25;

--Query 3
SELECT 
t.trainerName AS "Pokemon Trainer",
COUNT(p.evolvedFrom) AS "# of Evolved Pokemons",
COUNT(p.pokemonId) - COUNT(p.evolvedFrom) AS "# of Unevolved Pokemons"
FROM  trainer t LEFT JOIN pokemon p ON t.trainerId = p.trainerId
GROUP BY t .trainerName
ORDER BY t.trainerName;

--Query 4
SELECT TOP 1
trainerName AS "Pokemon Trainer", SUM(recordExpPoint)
FROM   trainer t LEFT JOIN pokemon a ON t.trainerId = a.trainerId
                 LEFT JOIN record b ON b.pokemonId = a.pokemonId
GROUP BY t.trainerName
ORDER BY SUM(recordExpPoint) DESC;

--Query 5

SELECT
a.pokemonName "Pokemon Name",
a.pokemonHeightCm "Height",
a.pokemonType "Type",
b.pokemonName "Evolved from"
FROM pokemon a
JOIN pokemon b ON a.evolvedFrom = b.pokemonId
WHERE a.evolvedFrom IS NOT NULL
AND a.pokemonHeightCm = (
                          SELECT
                          MAX(pokemonHeightCm)
                          FROM pokemon
                          WHERE pokemonType = a.pokemonType
                          AND evolvedFrom IS NOT NULL
                           )
ORDER BY a.pokemonHeightCm DESC;
