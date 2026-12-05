/// Audio Handler
if (instance_exists(obj_player)) {
    audio_listener_position(obj_player.x, obj_player.y, 0)
}

scr_workshop_ui_sync_visibility()
// Keep testing cheats together in the controller instead of player input.
if (keyboard_check(vk_alt)) {
    if (keyboard_check_pressed(ord("1"))
        and (global.game_state == GameState.COMBAT
            or global.game_state == GameState.WORKSHOP)) {
        // Discard the current wave and start the following wave.
        with (obj_enemy_parent) {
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
                and instance_number(obj_enemy_parent)
                    < global.wave_active_limit) {
                if (scr_wave_spawn_enemy()) {
                    global.wave_spawn_timer = global.wave_spawn_interval
                } else {
                    // Retry soon if every sampled edge position is blocked.
                    global.wave_spawn_timer = max(1, room_speed div 4)
                }
            }
        } else if (instance_number(obj_enemy_parent) == 0) {
            global.game_state = GameState.WORKSHOP
            // Clear shots when combat ends so none linger in the workshop.
            with (obj_enemyBullet) {
                instance_destroy()
            }

            // Present a fresh set of blueprints in the dedicated workshop room.
            scr_workshop_roll_options()
            room_goto(Workshop)
        }
        break

    case GameState.WORKSHOP:
        // The workshop script handles its controls and returns a requested action.
        var workshop_action = scr_workshop_ui_step()

        if (workshop_action == 1) {
            room_goto(Combat)
            scr_wave_start(global.wave_number + 1)
        } else if (workshop_action == 2) {
            game_restart()
        }
        break

    case GameState.GAME_OVER:
        // Combat objects stop updating in this state; R starts a fresh run.
        if (keyboard_check_pressed(ord("R"))) {
            game_restart()
        }
        break
}

// Use one music instance for the current phase, including room transitions.
var desired_track = -1
if (global.game_state == GameState.COMBAT) desired_track = snd_level1
else if (global.game_state == GameState.WORKSHOP) desired_track = snd_workshop

if (desired_track != music_track) {
    if (music_id != -1) audio_stop_sound(music_id)
    music_id = -1
    music_track = desired_track
    if (desired_track != -1) {
        music_id = audio_play_sound(desired_track, 1, true)
        // Match the measured average loudness of the menu and tutorial music.
        audio_sound_gain(music_id, desired_track == snd_level1 ? 0.44 : 0.33, 0)
    }
}
