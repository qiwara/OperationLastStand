# Operation Last Stand

## Overview
You are a tank operator deployed on the front lines of an ongoing war between many nations over disputed land. Unfortunately, an underhanded enemy ambush wipes out your squadron, leaving you as the sole survivor. Stranded without combat support or resupply, you fight a desperate last stand and survive against all odds. 

Luckily, you encounter a legendary black-market engineer eager to experiment with illegal prototypes and contraband. You agree to gather tank scraps from fallen enemies in exchange for their services to modify your tank’s combat capabilities. However, the engineer’s work is highly experimental and prone to side effects, so each upgrade is paired with an unknown side effect. 

You will need to fend off waves of enemies, each with their own combat tactics. The end of the war doesn't seem anywhere close, so the question now is: how long can you last against this endless assault?

## The Team: **We Tried**

* **Gavin Bates** - Programmer
* **Dustin Ray** - Artist
* **Derek Wang** - Producer
* **Qi Ye** - Designer

## Control & Instructions
* Move Forward - ```W```
* Move Backwards - ```S```
* Turn left - ```A```
* Turn left - ```D```
* Turret Direction - Mouse
* Shoot - ```LMB```
* Use ability slots 1-3 - ```Q```, ```E```, ```Space```
* Choose a workshop blueprint or replacement slot - ```1```, ```2```, ```3```
* Restart after game ends - ```R```
* Start the next wave from the workshop - ```Enter```

## Game Walkthrough
* Game Mechanics

  * Twin Stick Controls: Control movement with your keyboard and tank attacks with the mouse
  * Avoid bullets: Turn in place to control the direction you want to go, and then move forward or backwards
  * Defeat Enemies: Use your cannon to shoot at enemies to secure your safety
  * Survive Waves: Enemies spawn in groups from the edges of the arena. The active enemy count is capped, and each cleared wave adds more enemies.
  * Continue: Once every enemy in a wave is defeated, choose one of the three offered blueprints. After equipping it, press ```Enter``` on the workshop screen to begin the next wave. Press ```R``` there to restart the run.

## Cheat Codes
Note: Cheats are for testing purposes
* Instant loss (to test end state) - ```Z```
  
## Licensing Information
### Sprites & Art:
- All art created by Dustin Ray
  
### Music & Sound Effects:
- “Gun Shot 22." [ProductionCrate](https://www.productioncrate.com/search/shot?main_category=sfx)

- “High Distorted Gun Shot 3." [ProductionCrate](https://www.productioncrate.com/search/shot?main_category=sfx)

- “Old Camera Shutter Click.” [MixKit](https://mixkit.co/free-sound-effects/click/)

- “Metallic Crash 7.” [ProductionCrate](https://www.productioncrate.com/search/metallic%20explosion?main_category=sfx)

- “Giant Explosion 3.” [ProductionCrate](https://www.productioncrate.com/search/explosion?main_category=sfx)

## Acknowledgments
* Created for ITCS-4230 at UNCC Fall 2026

# Ability system

Player abilities are defined in `TankGame/scripts/scr_ability_system/`.
Add new blueprints to `scr_ability_catalog()` with a stable `id`, `name`,
`type`, `cooldown`, `description`, and an `effect`. Add active behavior to
`scr_ability_activate_slot()` or passive behavior to
`scr_ability_rebuild_passives()`.

Players have three fixed slots. After each cleared wave the workshop offers
three distinct catalog entries. Press 1, 2, or 3 to equip a blueprint. Once all
slots are full, choose a blueprint and then press 1, 2, or 3 again to choose
which slot to overwrite. Active slots use Q, E, and Space respectively. Their
cooldowns are shown in the combat HUD.

Current examples are Ram Dash and EMP (active), plus Heavy Bullets and
Reinforced Tracks (passive). Ability definitions are data records, while the
small effect handlers keep each new ability from requiring changes to the
player's slot or cooldown data structure.
