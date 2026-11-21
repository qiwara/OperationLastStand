// The light tank's unique behavior is pursuit plus aimed turret fire.
// Stunned tanks skip pursuit and shooting until the parent timer expires.
if (global.game_state == GameState.COMBAT
    and instance_exists(obj_player)
    and hp > 0
    and emp_stun_timer <= 0) {
    scr_tank_movement(obj_player, .5, 1.5, 250)
    var turret_diff = scr_tank_turret(obj_player, 6)

    if (abs(turret_diff) <= 10) {
        scr_tank_shoot(5)
    }
}

speed = clamp(speed, minSpeed, maxSpeed);
event_inherited()
