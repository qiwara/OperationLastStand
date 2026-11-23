// The minesweeper's unique behavior is a direct charge at the player.
// Do not charge while the EMP status is active.
if (global.game_state == GameState.COMBAT
    and instance_exists(obj_player)
    and hp > 0
    and emp_stun_timer <= 0) {
    scr_tank_movement(obj_player, .5, 100, 0)
}

speed = clamp(speed, minSpeed, maxSpeed);
event_inherited()
