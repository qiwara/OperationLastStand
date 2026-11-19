// Enemy decisions, navigation, and firing are disabled in non-combat phases.
if (global.game_state != GameState.COMBAT) {
    // Clear built-in motion so the tank stops after combat ends.
    speed = 0
    image_speed = 0
    exit
}

event_inherited()
if (instance_exists(obj_player)) {
    scr_tank_movement(obj_player, .5, 1.5, 250)
    var turret_diff = scr_tank_turret(obj_player, 6)
    
    if (abs(turret_diff) <= 10) {
        scr_tank_shoot(5)
    }
} else {
    speed = max(speed - 0.5, 0)
}
speed = clamp(speed, minSpeed, maxSpeed);
image_speed = (speed > 0) ? 0.35 : 0

if (hp <= 0) {
	instance_destroy()
}
