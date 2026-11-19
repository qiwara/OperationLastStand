// Enemy movement is paused while the controller is outside combat.
if (global.game_state != GameState.COMBAT) {
    // Clear built-in motion so the tank stops after combat ends.
    speed = 0
    image_speed = 0
    exit
}

if (instance_exists(obj_player)) {
    scr_tank_movement(obj_player, .5, 100, 0)
} else {
    speed = max(speed - 0.5, 0)
}

speed = clamp(speed, -8, 8);
image_speed = (speed > 0) ? 0.35 : 0

if (hp <= 0) {
	instance_destroy()
}
