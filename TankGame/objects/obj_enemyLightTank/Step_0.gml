if (instance_exists(obj_player)) {
    scr_tank_movement(obj_player, .5, 1.5);
    var turret_diff = scr_tank_turret(obj_player, 6);
    
    if (abs(turret_diff) <= 10) {
        scr_tank_shoot();
    }
} else {
    speed = max(speed - 0.5, 0);
}

speed = clamp(speed, minSpeed, maxSpeed);
image_speed = (speed > 0) ? 0.35 : 0;