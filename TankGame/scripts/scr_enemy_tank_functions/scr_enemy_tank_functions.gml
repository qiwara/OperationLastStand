function scr_enemy_tank_functions(){
}

function scr_tank_movement(target, turn_speed, max_spd) {
    var target_dir = point_direction(x, y, target.x, target.y);
    var hull_diff = angle_difference(target_dir, direction);
    direction += clamp(hull_diff, -turn_speed, turn_speed);
    image_angle = direction - 90;
    speed = min(speed + 0.5, max_spd);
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

function scr_tank_shoot() {
    if (!shootingCooldown) {
        var barrel_length = 25;
        var bullet_dir = turret_angle + 90;
        var spawn_x = x + lengthdir_x(barrel_length, bullet_dir);
        var spawn_y = y + lengthdir_y(barrel_length, bullet_dir);
        
        var bullet = instance_create_layer(spawn_x, spawn_y, "Instances", obj_enemyBullet);
        bullet.direction = bullet_dir;
        bullet.image_angle = bullet_dir;
        bullet.speed = 6;
        
        shootingCooldown = true;
        alarm[0] = room_speed * 1.5;
    }
}