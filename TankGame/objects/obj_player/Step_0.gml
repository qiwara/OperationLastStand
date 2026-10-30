if (keyboard_check(ord("W"))) {
	speed += accelerationVar;
}
if (keyboard_check(ord("S"))) {
	speed -= accelerationVar;
}
if (keyboard_check(ord("A"))) {
	direction += turningSpeed;
}
if (keyboard_check(ord("D"))) {
	direction -= turningSpeed;
}
if (!keyboard_check(ord("S")) and !keyboard_check(ord("W"))) {
	speed = 0;
}

shootingDirection = point_direction(x, y, mouse_x, mouse_y);
if (mouse_check_button(mb_left) and shootingCooldown == false) {
	shootingCooldown = true;
	alarm[0] = game_get_speed(gamespeed_fps)*shootCooldownSecs;
	// Shooting goes here.
}

image_angle = direction-90;

speed = clamp(speed, minSpeed, maxSpeed);