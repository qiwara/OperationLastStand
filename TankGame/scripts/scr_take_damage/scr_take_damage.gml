function scr_take_damage(target, damage_amount){
	if(variable_instance_exists(target, "hp")) {
		target.hp -= damage_amount
	}
}