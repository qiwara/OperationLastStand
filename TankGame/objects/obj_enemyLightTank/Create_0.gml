direction = 90;
speed = 0;
shootingDirection = 0;
shootingCooldown = false;
hp = maxHp;
turret_angle = direction - 90

turret = instance_create_layer(x, y, "Instances", obj_turret)
turret.parent = id;