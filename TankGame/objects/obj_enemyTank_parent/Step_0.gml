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