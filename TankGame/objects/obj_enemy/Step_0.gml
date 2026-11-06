if (instance_exists(obj_player)) {
	direction = point_direction(x, y, obj_player.x, obj_player.y)
	speed = 1;
}

image_angle = direction-90;

speed = clamp(speed, minSpeed, maxSpeed);