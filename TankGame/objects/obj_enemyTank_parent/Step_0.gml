// Shared tank animation timers should not continue outside active combat.
if (global.game_state != GameState.COMBAT) {
    // Keep any direct parent instances stationary outside active combat.
    speed = 0
    image_speed = 0
    exit
}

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
