/// Audio Handler
if (instance_exists(obj_player)) {
    audio_listener_position(obj_player.x, obj_player.y, 0)
}

// State transitions happen here so each phase has one clear entry condition.
switch (global.game_state) {
    case GameState.COMBAT:
        // Losing the player takes precedence over clearing the room.
        if (!instance_exists(obj_player)) {
            global.game_state = GameState.GAME_OVER
        } else if (!instance_exists(obj_enemyTank_parent)) {
            global.game_state = GameState.WORKSHOP
        }
        break

    case GameState.WORKSHOP:
        // The workshop screen is a placeholder until the shop is implemented.
        // Restart remains available so the current prototype can be replayed.
        if (keyboard_check_pressed(ord("R"))) {
            room_restart()
        }
        break

    case GameState.GAME_OVER:
        // Combat objects stop updating in this state; R starts a fresh run.
        if (keyboard_check_pressed(ord("R"))) {
            room_restart()
        }
        break
}
