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
    var enemies_remaining = global.wave_enemy_total
        - global.wave_spawned + instance_number(obj_enemyTank_parent)
    draw_text_transformed(center_x, screen_margin,
        "WAVE " + string(global.wave_number), ui_scale, ui_scale, 0)
    draw_text_transformed(center_x, screen_margin + 42 * ui_scale,
        "ENEMIES LEFT: " + string(enemies_remaining),
        0.65 * ui_scale, 0.65 * ui_scale, 0)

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
        // A centered panel keeps every workshop message within the visible GUI.
        draw_set_alpha(0.88)
        draw_set_color(c_black)
        draw_rectangle(screen_margin, screen_margin,
            gui_width - screen_margin, gui_height - screen_margin, false)
        draw_set_alpha(1)
        draw_set_halign(fa_center)
        draw_set_valign(fa_top)

        draw_set_color(c_green)
        var title_text = "WAVE " + string(global.wave_number) + " CLEARED"
        var title_scale = min(1.25 * ui_scale,
            (gui_width - 2 * screen_margin) / string_width(title_text))
        draw_text_transformed(center_x, screen_margin + 20 * ui_scale,
            title_text, title_scale, title_scale, 0)

        var workshop_heading = ""
        if (global.workshop_needs_slot) {
            var pending_ability = global.workshop_options[
                global.workshop_pending_choice
            ]
            workshop_heading = "Replace a slot with " + pending_ability.name
                + " (press 1, 2, or 3)"
            draw_set_color(c_yellow)
        } else if (array_length(global.workshop_options) > 0) {
            workshop_heading = "Choose one blueprint - press 1, 2, or 3"
            draw_set_color(c_white)
        }

        if (workshop_heading != "") {
            var heading_width = gui_width - 2 * screen_margin
            var heading_scale = min(0.82 * ui_scale,
                heading_width / string_width(workshop_heading))
            draw_text_transformed(center_x, screen_margin + 78 * ui_scale,
                workshop_heading, heading_scale, heading_scale, 0)
        }

        if (array_length(global.workshop_options) > 0) {
            // Give each option its own card and scale its text to fit inside.
            var cards_top = screen_margin + 132 * ui_scale
            var footer_space = 82 * ui_scale
            var card_gap = 12 * ui_scale
            var card_height = (gui_height - cards_top - footer_space
                - 2 * screen_margin - 2 * card_gap) / 3
            var card_width = min(gui_width - 2 * screen_margin - 32 * ui_scale,
                1120 * ui_scale)
            var text_width = card_width - 48 * ui_scale

            for (var option_index = 0;
                option_index < array_length(global.workshop_options);
                option_index++) {
                var option = global.workshop_options[option_index]
                var card_top = cards_top + option_index
                    * (card_height + card_gap)
                var card_bottom = card_top + card_height
                var card_title = string(option_index + 1) + ". " + option.name
                    + " [" + string_upper(option.type) + "]"
                var card_title_scale = min(0.9 * ui_scale,
                    text_width / string_width(card_title))
                var card_description_scale = min(0.74 * ui_scale,
                    text_width / string_width(option.description))

                draw_set_alpha(0.72)
                draw_set_color(c_dkgray)
                draw_rectangle(center_x - card_width / 2, card_top,
                    center_x + card_width / 2, card_bottom, false)
                draw_set_alpha(1)
                draw_set_color(c_white)
                draw_set_valign(fa_middle)
                draw_text_transformed(center_x,
                    card_top + card_height * 0.38,
                    card_title, card_title_scale, card_title_scale, 0)
                draw_text_transformed(center_x,
                    card_top + card_height * 0.65,
                    option.description, card_description_scale,
                    card_description_scale, 0)
            }
        } else {
            // Keep the post-selection confirmation and continue prompt together.
            var continue_text = "Press ENTER to start the next wave"
            var continue_scale = min(0.82 * ui_scale,
                (gui_width - 2 * screen_margin) / string_width(continue_text))
            draw_set_color(c_white)
            draw_text_transformed(center_x, center_y,
                "Blueprint equipped", 0.9 * ui_scale, 0.9 * ui_scale, 0)
            draw_text_transformed(center_x, center_y - 100 * ui_scale,
                continue_text, continue_scale, continue_scale, 0)
        }

        draw_set_color(c_white)
        draw_text_transformed(center_x, gui_height - screen_margin
            - 28 * ui_scale, "Press R to restart",
            0.65 * ui_scale, 0.65 * ui_scale, 0)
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
