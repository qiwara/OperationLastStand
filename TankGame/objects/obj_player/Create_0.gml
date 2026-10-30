direction = 90;
speed = 0;
shootingDirection = 0;
shootingCooldown = false;
hp = maxHp;

turret = instance_create_layer(x, y, "Instances", obj_turret)
turret.player = true;