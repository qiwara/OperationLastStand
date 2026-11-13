if (instance_exists(obj_player)) {
    var missing_hp = obj_player.maxHp - obj_player.hp;
    image_index = clamp(floor(missing_hp / 20), 0, image_number - 1);
}
else {
	image_index = 5;
}