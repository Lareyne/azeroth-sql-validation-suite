# ⚔️ Azeroth SQL Validation Suite

## About the Project
This is a simple database testing project using a World of Warcraft theme. As a QA tester, sometimes bugs happen behind the scenes in the database rather than on the screen. I built this project to practice writing basic SQL queries that actively hunt for data mistakes and bypassed restrictions.

The project uses two simple tables: one for **Characters** (storing player profiles) and one for **Inventory** (storing in-game items). 

---

## Hidden Bugs I Checked For

### 🔍 Test Case 1: Finding Missing Data (NULL Values)
* **What I tested:** In a live game, every active character must have a character class (like Mage or Shaman). I wanted to check if any accounts were accidentally created with this field left completely blank.
* **The Query:** 
  SELECT * FROM characters WHERE class IS NULL;
* **What it found:** This query caught a bug. It pulled up the character Leeroy, who was active but had no class assigned.

### 🔍 Test Case 2: Checking Game Rules (Table JOINs)
* **What I tested:** Game policy states that banned players should have their accounts frozen and cannot own active items. Because character details and inventory items live on two separate tables, I used a JOIN to link them together by the character's ID number to see if any banned accounts still held items.
* **The Query:** 
  SELECT characters.name, characters.account_status, inventory.item_name FROM characters JOIN inventory ON characters.character_id = inventory.owner_character_id WHERE characters.account_status = 'Banned';
* **What it found:** This query caught a major logic mistake. It revealed that Arthas was flagged as Banned, but his legendary sword, Ashbringer, was still active in his inventory.

---

## What This Project Shows
This project demonstrates my foundational understanding of database testing, specifically:
* How to filter data using **WHERE** to find missing information.
* How to use basic **JOIN** commands to compare data across multiple tables.
* How to use **SQL from a QA perspective** to verify backend rules.
