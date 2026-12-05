// Player input and movement only run during combat. This also keeps the tank
// from moving behind the workshop or game-over overlay.
if (global.game_state != GameState.COMBAT) {
    // Clear GameMaker's built-in motion as well as skipping player input.
    speed = 0
    image_speed = 0
    scr_keep_tank_in_room(id)
    exit
}

// Tick ability cooldowns and read active ability keybinds during combat only.
scr_ability_update(id)

if (scr_ability_update_dash(id)) {
    // Built-in motion must not add movement beyond the dash distance.
    speed = 0
    image_speed = 0.35
    turret_angle = point_direction(x, y, mouse_x, mouse_y) - 90
    exit
}

if (keyboard_check(ord("W")) or keyboard_check(vk_up)) {
	speed += accelerationVar;
}
if (keyboard_check(ord("S"))  or keyboard_check(vk_down)) {
	speed -= accelerationVar;
}
if (keyboard_check(ord("A"))  or keyboard_check(vk_left)) {
	direction += turningSpeed;
}
if (keyboard_check(ord("D"))  or keyboard_check(vk_right)) {
	direction -= turningSpeed;
}
if ((!keyboard_check(ord("S")) and !keyboard_check(vk_down)) and (!keyboard_check(ord("W")) and !keyboard_check(vk_up))) {
	speed = 0;
}

image_angle = direction-90;
var mouse_dir = point_direction(x, y, mouse_x, mouse_y)
turret_angle = mouse_dir - 90

speed = clamp(speed, minSpeed, maxSpeed);
image_speed = (speed > 0) ? 0.35 : 0
scr_keep_tank_in_room(id)

if (hp <= 0) {
	instance_destroy();
}
