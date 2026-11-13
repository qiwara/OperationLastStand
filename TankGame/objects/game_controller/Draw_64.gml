if !(instance_exists(obj_player)) {
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_red);
	draw_text_transformed((room_width/2), (room_height/2)-100, "YOU DIED", 5, 5, 0);
	draw_text_transformed((room_width/2), (room_height/2)+100, "Press 'R' to restart", 3, 3, 0);
}

else if !(instance_exists(obj_enemyTank_parent)) {
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_green);
	draw_text_transformed((room_width/2), (room_height/2)-100, "YOU WIN", 5, 5, 0);
	draw_text_transformed((room_width/2), (room_height/2)+100, "Press 'R' to restart", 3, 3, 0);
}