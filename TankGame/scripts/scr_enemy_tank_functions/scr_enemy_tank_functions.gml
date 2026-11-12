function scr_enemy_tank_functions(){
	/*
	General name of the script, does not have any functionality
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
    if (!instance_exists(target)) {
        speed = max(speed - 0.5, 0)
        return
    }

    var target_dir = point_direction(x, y, target.x, target.y)
    var dist = point_distance(x, y, target.x, target.y)
    var hull_diff = angle_difference(target_dir, direction)
    direction += clamp(hull_diff, -turn_speed, turn_speed)
    image_angle = direction - 90

    if (dist > stop_distance) {
        // Slow down when badly misaligned so the tank doesn't orbit the target
        var alignment = max(0, dcos(hull_diff))
        speed = min(speed + 0.5, max_spd * alignment)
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
    if (!instance_exists(target)) {
        return 0
    }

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
        @cooldown - The time between each bullet being shot.

    Extra:
        This function only works for enemy tanks with functional turrets
        All other enemies or player should not use this function.
*/
function scr_tank_shoot(cooldown) {
    if (shootingCooldown) {
        return
    }

    var bullet_dir = turret_angle + 90
    var spawn_x = x + lengthdir_x(25, bullet_dir)
    var spawn_y = y + lengthdir_y(25, bullet_dir)

    var bullet = instance_create_layer(spawn_x, spawn_y, "Instances", obj_enemyBullet)
    bullet.direction = bullet_dir
    bullet.image_angle = bullet_dir
    bullet.speed = 6

    var snd = audio_play_sound_at(snd_tankFiring, x, y, 0, 100, 600, 1, false, 1)
    audio_sound_pitch(snd, random_range(0.9, 1.1))
    turret_frame = 0
    turret_timer = 10

    shootingCooldown = true
    alarm[0] = round(game_get_speed(gamespeed_fps) * cooldown)
}