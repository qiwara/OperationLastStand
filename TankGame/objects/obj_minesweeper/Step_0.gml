// The minesweeper's unique behavior is a direct charge at the player.
if (global.game_state == GameState.COMBAT
    and instance_exists(obj_player)
    and hp > 0) {
    scr_tank_movement(obj_player, .5, 100, 0)
}

speed = clamp(speed, -8, 8);
event_inherited()
