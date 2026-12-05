/*
    Take Damage
        Inflicts damage to the target objects healthpool
    
    Args:
        @target - The object to damage
        @damage_amount - The amount of damage to be given to the target

    Extra:
        Can be used for all tanks, enemy and player.
*/
function scr_take_damage(target, damage_amount) {
    if (!instance_exists(target) or !variable_instance_exists(target, "hp")) {
        return -1
    }

    if (target.object_index == obj_player and target.plating_shield > 0) {
        target.plating_shield -= 1
        return target.hp
    }

    target.hp = max(target.hp - damage_amount, 0)
    return target.hp
}