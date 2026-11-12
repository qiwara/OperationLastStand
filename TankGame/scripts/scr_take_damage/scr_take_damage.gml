/*
	Take Damage
		Inflicts damage to the target objects healthpool
	
	Args:
		@target - The object to damage
		@damage_amount - The amount of damage to be given to the target

	Extra:
		Can be used for all tanks, enemy and player.

*/

function scr_take_damage(target, damage_amount){
	if(variable_instance_exists(target, "hp")) {
		target.hp -= damage_amount
	}
}