if (player == true) {
	shootingDirection = point_direction(x, y, mouse_x, mouse_y);
	if (mouse_check_button(mb_left) and shootingCooldown == false) {
		shootingCooldown = true;
		alarm[0] = game_get_speed(gamespeed_fps)*shootCooldownSecs;
		// Shooting goes here.
		bullet = instance_create_layer(x, y, "Instances", obj_bullet);
		bullet.direction = shootingDirection;
	}
}