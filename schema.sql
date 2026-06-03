--This table stores all the basic information about the game's players.
CREATE TABLE characters (
  character_id INTEGER PRIMARY KEY,
  name TEXT, 
  class TEXT,
  account_status TEXT );
 
--This table keeps track of the items in the game and who owns them.
CREATE TABLE inventory (
  item_id INTEGER PRIMARY KEY,
  item_name TEXT,
  owner_character_id INTEGER );

--This adds four players to the database to use for testing.
INSERT INTO characters (character_id, name, class, account_status) VALUES
  (1, 'Thrall', 'Shaman', 'Active'),
  (2, 'Jaina', 'Mage', 'Active'),
  (3, 'Leeroy', NULL, 'Active'),
  (4, 'Arthas', 'Death Knight', 'Banned');

--This adds two weapons to the database and assigns them to specific players.
INSERT INTO inventory (item_id, item_name, owner_character_id) VALUES
  (901, 'Sulfuras, Hand of Ragnaros', 1),
  (902, 'Ashbringer', 4);
  
