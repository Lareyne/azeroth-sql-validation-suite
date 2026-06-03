--This retrieves all of the stored character records from the database at once.
SELECT *
FROM characters
WHERE class IS NULL; 

--This retrieves a table that shows character name, account status, and the item they own.
SELECT characters.name, characters.account_status, inventory.item_name
FROM characters
JOIN inventory ON characters.character_id = inventory.owner_character_id
WHERE characters.account_status ='Banned';
