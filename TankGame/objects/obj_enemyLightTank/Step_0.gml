if (instance_exists(obj_player)) {
    scr_tank_movement(obj_player, .5, 1.5, 250)
    var turret_diff = scr_tank_turret(obj_player, 6)
    
    if (abs(turret_diff) <= 10) {
        scr_tank_shoot(5)
    }
} else {
    speed = max(speed - 0.5, 0)
}

if (turret_timer > 0) {
    turret_timer -= 1
    if (turret_timer <= 0) {
        turret_frame = 0
    }
}
speed = clamp(speed, minSpeed, maxSpeed);
image_speed = (speed > 0) ? 0.35 : 0

if (hp <= 0) {
	instance_destroy()
}