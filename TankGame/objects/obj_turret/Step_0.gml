// Turret aiming and firing are combat actions, so pause them between phases.
if (global.game_state != GameState.COMBAT) {
	exit
}

if (player == true) {
	x = obj_player.x;
	y = obj_player.y;
	shootingDirection = point_direction(x, y, mouse_x, mouse_y);
	image_angle = shootingDirection-90;
	if (mouse_check_button(mb_left) and shootingCooldown == false) {
		shootingCooldown = true;
		alarm[0] = game_get_speed(gamespeed_fps)*shootCooldownSecs;
		// Shooting goes here.
		bullet = instance_create_layer(x, y, "Instances", obj_playerBullet);
		bullet.direction = shootingDirection;
		// Copy the player's current damage into this projectile.
		bullet.damage = obj_player.dmg;
	}
}
/* else {	x = parent.x;
	y = parent.y;
	if (instance_exists(obj_player)) {
		shootingDirection = point_direction(x, y, obj_player.x, obj_player.y)
		if (shootingCooldown == false) {
			shootingCooldown = true;
			alarm[0] = game_get_speed(gamespeed_fps)*shootCooldownSecs;
			// Shooting goes here.
			bullet = instance_create_layer(x, y, "Instances", obj_bullet);
			bullet.direction = shootingDirection;
		}
	}
	image_angle = shootingDirection-90;
}
