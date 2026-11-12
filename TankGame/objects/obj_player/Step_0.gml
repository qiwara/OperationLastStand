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

image_angle = direction-90;
var mouse_dir = point_direction(x, y, mouse_x, mouse_y)
turret_angle = mouse_dir - 90

speed = clamp(speed, minSpeed, maxSpeed);
image_speed = (speed > 0) ? 0.35 : 0