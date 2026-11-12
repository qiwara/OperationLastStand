function scr_enemy_tank_functions(){
	/*
	General name of the script, does not have any functionality, 
	and it doesnt need any.
	*/
}

/*
	Tank Movement
		Moves the tank towards the set object.
	
	Args:
		@target - the obj you want the tank to move towards
		@turn_speed - the speed the tank turns towards the target
		@max_spd - the maximum speed it moves towards the target
		@stop_distance - the closest distance it will reach target before stopping
*/
function scr_tank_movement(target, turn_speed, max_spd, stop_distance) {
    var target_dir = point_direction(x, y, target.x, target.y)
    var dist = point_distance(x, y, target.x, target.y)
    var hull_diff = angle_difference(target_dir, direction)
    direction += clamp(hull_diff, -turn_speed, turn_speed)
    image_angle = direction - 90
    
    if (dist > stop_distance) {
        speed = min(speed + 0.5, max_spd)
    } else {
        speed = max(speed - 0.5, 0)
    }
}


/*
	Tank Turret
		Moves the enemy tanks turret towards the set object.
	
	Args:
		@target - the obj you want the turret to aim towards
		@turn_speed - the speed at which the turret turns
*/

function scr_tank_turret(target, turn_speed) {
    var target_dir = point_direction(x, y, target.x, target.y)
    var target_turret_angle = target_dir - 90
    var turret_diff = angle_difference(target_turret_angle, turret_angle)
    turret_angle += clamp(turret_diff, -turn_speed, turn_speed)
    
    return turret_diff
}


/*
	Tank Shooting
		Shoots an object, enemyBullet, at the set object.
		
	Args:
		@_cooldown - The time between each bullet being shot.

	Extra:
		This function only works for enemy tanks with functional turrets
		All other enemies or player should not use this function.
*/
function scr_tank_shoot(_cooldown) {
    if (!shootingCooldown) {
        var bullet_dir = turret_angle + 90
        var spawn_x = x + lengthdir_x(25, bullet_dir)
        var spawn_y = y + lengthdir_y(25, bullet_dir)
        
        var bullet = instance_create_layer(spawn_x, spawn_y, "Instances", obj_enemyBullet)
        bullet.direction = bullet_dir
        bullet.image_angle = bullet_dir
        bullet.speed = 6
		
		audio_play_sound(snd_tankFiring, 1, false)
		turret_frame = 1
		turret_timer = 10
        
        shootingCooldown = true;
        alarm[0] = game_get_speed(gamespeed_fps) * _cooldown
    }
}