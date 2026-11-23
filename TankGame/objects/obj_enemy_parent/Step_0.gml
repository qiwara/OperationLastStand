// Shared enemy lifecycle and movement behavior belongs to the parent.
if (hp <= 0) {
    instance_destroy()
    exit
}

// Freeze built-in motion and sprite animation between combat phases.
if (global.game_state != GameState.COMBAT) {
    speed = 0
    image_speed = 0
    scr_keep_tank_in_room(id)
    exit
}

if (emp_stun_timer > 0) {
    // Stop movement and animation while stunned, then resume after the timer.
    emp_stun_timer -= 1
    speed = 0
    image_speed = 0
    scr_keep_tank_in_room(id)
    exit
}

// All enemies slow down when there is no player target.
if (!instance_exists(obj_player)) {
    speed = max(speed - 0.5, 0)
}

// Use the shared movement animation rule after child AI updates speed.
image_speed = (speed > 0) ? 0.35 : 0

// Shared turret firing animation timer.
if (turret_timer > 0) {
    turret_timer -= 1

    if (turret_timer > 5) {
        turret_frame = 0
    } else if (turret_timer > 0) {
        turret_frame = 1
    } else {
        turret_frame = turret_rest_frame
    }
}

// Child AI has set speed and direction; prevent its next move leaving the room.
scr_keep_tank_in_room(id)
