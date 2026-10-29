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

shootingDirection = point_direction(x, y, mouse_x, mouse_y);
if (mouse_check_button(1) and shootingCooldown == false) {
	shootingCooldown = true;
	alarm[0] = 60;
	// Shooting goes here.
}

image_angle = direction-90;

speed = clamp(speed, minSpeed, maxSpeed);