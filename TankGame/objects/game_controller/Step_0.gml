/// Audio Handler
if (instance_exists(obj_player)) {
    audio_listener_position(obj_player.x, obj_player.y, 0)
}

// Hide persistent combat characters while the dedicated workshop room is active.
var in_combat_room = (room == Combat)
if (instance_exists(obj_player)) {
    obj_player.visible = in_combat_room
}
if (instance_exists(obj_turret)) {
    obj_turret.visible = in_combat_room
}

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
        // Select an offer by number or by clicking its visible card.
        var choice = -1

        if (keyboard_check_pressed(ord("1"))) {
            choice = 0
        } else if (keyboard_check_pressed(ord("2"))) {
            choice = 1
        } else if (keyboard_check_pressed(ord("3"))) {
            choice = 2
        } else if (!global.workshop_needs_slot
            and mouse_check_button_pressed(mb_left)
            and array_length(global.workshop_options) > 0) {
            var gui_width = display_get_gui_width()
            var gui_height = display_get_gui_height()
            var ui_scale = clamp(min(gui_width / 1920, gui_height / 1080),
                0.65, 1)
            var screen_margin = max(24, 36 * ui_scale)
            var cards_top = screen_margin + 132 * ui_scale
            var footer_space = 82 * ui_scale
            var card_gap = 12 * ui_scale
            var card_height = (gui_height - cards_top - footer_space
                - 2 * screen_margin - 2 * card_gap) / 3
            var card_width = min(gui_width - 2 * screen_margin - 32 * ui_scale,
                1120 * ui_scale)
            var mouse_gui_x = device_mouse_x_to_gui(0)
            var mouse_gui_y = device_mouse_y_to_gui(0)

            for (var card_index = 0;
                card_index < array_length(global.workshop_options);
                card_index++) {
                var card_top = cards_top + card_index
                    * (card_height + card_gap)
                var card_bottom = card_top + card_height
                var card_left = gui_width / 2 - card_width / 2
                var card_right = gui_width / 2 + card_width / 2

                if (mouse_gui_x >= card_left and mouse_gui_x <= card_right
                    and mouse_gui_y >= card_top and mouse_gui_y <= card_bottom) {
                    choice = card_index
                    break
                }
            }
        }

        // The first selection installs into an empty slot or asks which slot
        // to replace; while replacing, number keys select the destination slot.
        if (choice >= 0 and choice < array_length(global.workshop_options)) {
            if (!global.workshop_needs_slot) {
                var empty_slot = scr_ability_first_empty(obj_player)

                if (empty_slot >= 0) {
                    scr_ability_equip(obj_player, empty_slot + 1,
                        global.workshop_options[choice].id)
                    global.workshop_options = []
                } else {
                    global.workshop_pending_choice = choice
                    global.workshop_needs_slot = true
                }
            } else {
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
            // Return to combat only after an upgrade has been installed.
            room_goto(Combat)
            scr_wave_start(global.wave_number + 1)
        }

        if (keyboard_check_pressed(ord("R"))) {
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
