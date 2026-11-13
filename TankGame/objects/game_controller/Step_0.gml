/// Audio Handler
if (instance_exists(obj_player)) {
    audio_listener_position(obj_player.x, obj_player.y, 0)
}

if (!(instance_exists(obj_player)) or !(instance_exists(obj_enemyTank_parent))) {
	if (keyboard_check_pressed(ord("R"))) {
		room_restart();
	}
}