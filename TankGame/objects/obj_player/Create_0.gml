direction = 90;
speed = 0;
hp = maxHp;
turret_angle = 0

turret = instance_create_layer(x, y, "Instances", obj_turret)
turret.player = true;