direction = 90;
speed = 0;
hp = maxHp;
turret_angle = 0

turret = instance_create_layer(x, y, "Instances", obj_turret_tutorial)
turret.player = true;

// Ability slots store data records so new abilities can be added to the
// catalog without changing the player object structure.
scr_ability_initialize(id)
