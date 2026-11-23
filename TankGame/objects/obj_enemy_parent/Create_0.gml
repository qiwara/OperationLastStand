
// Spawn Direction & Push off from other tanks amount
push_amount = 2

if (x < 200) {
	direction = 0;
}
else if (x > 1700) {
	direction = 180;
}
else if (y < 200) {
	direction = 270;
}
else {
	direction = 90;
}

// Cannon Handling
shootingCooldown = false
turret_angle = direction - 90
turret_rest_frame = 2
turret_frame = turret_rest_frame
turret_timer = 0


// Path Finding
nav_path = path_add()
nav_point = 0
nav_timer = irandom(20)
nav_repath_time = 30
nav_reach = 16

// Setting stats to variables
// EMP abilities set this timer; zero means the enemy can act normally.
emp_stun_timer = 0
