// Draw the HUD and state overlays in GUI coordinates so they stay fixed on screen.
var gui_width = display_get_gui_width()
var gui_height = display_get_gui_height()
var center_x = gui_width / 2
var center_y = gui_height / 2
var ui_scale = clamp(min(gui_width / 1920, gui_height / 1080), 0.65, 1)
var screen_margin = max(24, 36 * ui_scale)

draw_set_font(fnt_pixel)
draw_set_color(c_white)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_alpha(1)

if (global.game_state == GameState.COMBAT) {
    // Keep wave status at the top center of the screen.
	audio_play_sound(snd_level1, 1, true)
    var enemies_remaining = global.wave_enemy_total
        - global.wave_spawned + instance_number(obj_enemy_parent)
    draw_text_transformed(center_x, screen_margin,
        "WAVE " + string(global.wave_number), ui_scale, ui_scale, 0)
    draw_text_transformed(center_x, screen_margin + 60 * ui_scale,
        "ENEMIES LEFT: " + string(enemies_remaining),
        0.5 * ui_scale, 0.5 * ui_scale, 0)

    if (instance_exists(obj_player)) {
        // Anchor ability status at the lower left, away from the health bar.
        var slot_keys = ["Q", "E", "SPACE"]
        var panel_width = min(470 * ui_scale, gui_width - 2 * screen_margin)
        var panel_height = 126 * ui_scale
        var panel_left = screen_margin
        var panel_top = gui_height - panel_height - screen_margin

        draw_set_alpha(0.72)
        draw_set_color(c_black)
        draw_rectangle(panel_left, panel_top,
            panel_left + panel_width, panel_top + panel_height, false)
        draw_set_alpha(1)
        draw_set_color(c_white)
        draw_set_halign(fa_left)
        draw_set_valign(fa_middle)

        for (var slot_index = 0;
            slot_index < array_length(obj_player.ability_slots);
            slot_index++) {
            var slot = obj_player.ability_slots[slot_index]
            var slot_label = slot_keys[slot_index] + ": empty"

            if (!is_undefined(slot)) {
                slot_label = slot_keys[slot_index] + ": " + slot.name
                var cooldown_seconds = obj_player.ability_cooldowns[slot_index]
                    / room_speed

                if (cooldown_seconds > 0) {
                    slot_label += " (" + string_format(cooldown_seconds, 1, 1)
                        + "s)"
                } else if (slot.type == "active") {
                    slot_label += " (READY)"
                }

                if (slot.effect == "plating_shield") {
                    slot_label += obj_player.plating_shield ? " (ARMED)" : " (USED)"
                } else if (slot.effect == "lifesteal") {
                    slot_label += " (" + string(obj_player.kill_count) + "/"
                        + string(obj_player.lifesteal_kills_needed) + ")"
                }
            }

            var slot_y = panel_top + (slot_index + 0.5)
                * (panel_height / 3)
            draw_text_transformed(panel_left + 14 * ui_scale, slot_y,
                slot_label, 0.68 * ui_scale, 0.68 * ui_scale, 0)
        }
    }
}

switch (global.game_state) {
    case GameState.WORKSHOP:
        scr_workshop_ui_draw()
		audio_play_sound(snd_workshop, 1, true)
        break

    case GameState.GAME_OVER:
        // Center game-over messages using the same screen-safe GUI coordinates.
        draw_set_color(c_red)
        draw_text_transformed(center_x, center_y - 70 * ui_scale,
            "YOU DIED", 1.5 * ui_scale, 1.5 * ui_scale, 0)
        draw_set_color(c_white)
        draw_text_transformed(center_x, center_y,
            "Waves survived: " + string(global.wave_number - 1),
            0.9 * ui_scale, 0.9 * ui_scale, 0)
        draw_text_transformed(center_x, center_y + 70 * ui_scale,
            "Press R to restart", 0.8 * ui_scale, 0.8 * ui_scale, 0)
        break
}

draw_set_alpha(1)
draw_set_color(c_white)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
