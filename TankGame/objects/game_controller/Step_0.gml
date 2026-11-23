/// Audio Handler
if (instance_exists(obj_player)) {
    audio_listener_position(obj_player.x, obj_player.y, 0)
}

// Keep testing cheats together in the controller instead of player input.
if (keyboard_check(vk_alt)) {
    if (keyboard_check_pressed(ord("1"))
        and (global.game_state == GameState.COMBAT
            or global.game_state == GameState.WORKSHOP)) {
        // Discard the current wave and start the following wave.
        with (obj_enemyTank_parent) {
            instance_destroy()
        }

        with (obj_enemyBullet) {
            instance_destroy()
        }

        with (obj_playerBullet) {
            instance_destroy()
        }

        scr_wave_start(global.wave_number + 1)
    }

    if (keyboard_check_pressed(ord("2"))
        and global.game_state == GameState.COMBAT
        and instance_exists(obj_player)) {
        // Restore the player to full health.
        obj_player.hp = obj_player.maxHp
    }

    if (keyboard_check_pressed(ord("3"))
        and global.game_state == GameState.COMBAT
        and instance_exists(obj_player)) {
        // Remove the player to trigger the game-over state.
        with (obj_player) {
            instance_destroy()
        }
    }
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
            // Clear shots when combat ends so none linger in the workshop.
            with (obj_enemyBullet) {
                instance_destroy()
            }

            // Present a fresh set of blueprints only after the wave is cleared.
            scr_workshop_roll_options()
        }
        break

    case GameState.WORKSHOP:
        // The first key selects a blueprint; if full, a second key selects its
        // replacement slot. The wave cannot continue until the choice is made.
        if (keyboard_check_pressed(ord("1"))
            or keyboard_check_pressed(ord("2"))
            or keyboard_check_pressed(ord("3"))) {
            var choice = 0

            if (keyboard_check_pressed(ord("2"))) {
                choice = 1
            } else if (keyboard_check_pressed(ord("3"))) {
                choice = 2
            }

            if (!global.workshop_needs_slot) {
                // Fill open slots automatically to reduce unnecessary prompts.
                var empty_slot = scr_ability_first_empty(obj_player)

                if (empty_slot >= 0) {
                    scr_ability_equip(obj_player, empty_slot + 1,
                        global.workshop_options[choice].id)
                    global.workshop_options = []
                } else {
                    // Keep the selected blueprint while asking which slot to replace.
                    global.workshop_pending_choice = choice
                    global.workshop_needs_slot = true
                }
            } else {
                // Replace the chosen slot; equipping recalculates passive effects.
                var selected_ability = global.workshop_options[
                    global.workshop_pending_choice
                ]
                scr_ability_equip(obj_player, choice + 1, selected_ability.id)
                global.workshop_needs_slot = false
                global.workshop_options = []
            }
        }

        if (keyboard_check_pressed(vk_enter)
            and array_length(global.workshop_options) == 0) {
            // Only an installed blueprint allows the next wave to start.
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
