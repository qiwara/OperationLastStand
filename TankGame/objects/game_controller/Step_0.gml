/// Audio Handler
if (instance_exists(obj_player)) {
    audio_listener_position(obj_player.x, obj_player.y, 0)
}

// State transitions happen here so each phase has one clear entry condition.
switch (global.game_state) {
    case GameState.COMBAT:
        // Losing the player takes precedence over advancing the wave.
        if (!instance_exists(obj_player)) {
            global.game_state = GameState.GAME_OVER
        } else if (global.wave_spawned < global.wave_enemy_total) {
            if (global.wave_spawn_timer > 0) {
                global.wave_spawn_timer -= 1
            }

            if (global.wave_spawn_timer <= 0
                and instance_number(obj_enemyTank_parent)
                    < global.wave_active_limit) {
                if (scr_wave_spawn_enemy()) {
                    global.wave_spawn_timer = global.wave_spawn_interval
                } else {
                    // Retry soon if every sampled edge position is blocked.
                    global.wave_spawn_timer = max(1, room_speed div 4)
                }
            }
        } else if (instance_number(obj_enemyTank_parent) == 0) {
            global.game_state = GameState.WORKSHOP
        }
        break

    case GameState.WORKSHOP:
        // The shop is still a placeholder; Enter begins the next wave.
        // Restart remains available for quick prototype testing.
        if (keyboard_check_pressed(vk_enter)
            or keyboard_check_pressed(vk_space)) {
            scr_wave_start(global.wave_number + 1)
        }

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
