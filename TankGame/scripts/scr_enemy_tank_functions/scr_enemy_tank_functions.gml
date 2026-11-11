function scr_enemy_tank_functions(){
}

function scr_tank_movement(target, turn_speed, max_spd, stop_distance) {
    var target_dir = point_direction(x, y, target.x, target.y);
    var dist = point_distance(x, y, target.x, target.y);
    var hull_diff = angle_difference(target_dir, direction);
    direction += clamp(hull_diff, -turn_speed, turn_speed);
    image_angle = direction - 90;
    
    if (dist > stop_distance) {
        speed = min(speed + 0.5, max_spd);
    } else {
        speed = max(speed - 0.5, 0);
    }
}

function scr_tank_turret(target, turn_speed) {
    var target_dir = point_direction(x, y, target.x, target.y);
    var target_turret_angle = target_dir - 90;
    var turret_diff = angle_difference(target_turret_angle, turret_angle);
    turret_angle += clamp(turret_diff, -turn_speed, turn_speed);
    
    if (instance_exists(turret)) {
        turret.x = x;
        turret.y = y;
        turret.image_angle = turret_angle;
    }
    
    return turret_diff;
}

function scr_tank_shoot(_cooldown) {
    if (!shootingCooldown) {
        var bullet_dir = turret_angle + 90;
        var spawn_x = x + lengthdir_x(25, bullet_dir);
        var spawn_y = y + lengthdir_y(25, bullet_dir);
        
        var bullet = instance_create_layer(spawn_x, spawn_y, "Instances", obj_enemyBullet);
        bullet.direction = bullet_dir;
        bullet.image_angle = bullet_dir;
        bullet.speed = 6;
		
		audio_play_sound(snd_tankFiring, 1, false)
		turret_frame = 1
		turret_timer = 10
        
        shootingCooldown = true;
        alarm[0] = game_get_speed(gamespeed_fps) * _cooldown;
    }
}