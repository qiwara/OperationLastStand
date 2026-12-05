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
        var slot_keys = ["Q:", "E:", "Space:"]
        var icon_size = 64 * ui_scale
        var label_scale = 0.68 * ui_scale
        var label_gap = 10 * ui_scale
        var row_gap = 10 * ui_scale

        var slot_count = array_length(obj_player.ability_slots)
        var column_height = slot_count * icon_size + (slot_count - 1) * row_gap
        var column_top = gui_height - screen_margin - column_height
        var label_x = screen_margin

        for (var slot_index = 0; slot_index < slot_count; slot_index++) {
            var slot = obj_player.ability_slots[slot_index]
            var icon_top = column_top + slot_index * (icon_size + row_gap)
            var row_y = icon_top + icon_size / 2
            var slot_x = label_x
                + string_width(slot_keys[slot_index]) * label_scale + label_gap

            draw_set_color(c_white)
            draw_set_halign(fa_left)
            draw_set_valign(fa_middle)
            draw_text_transformed(label_x, row_y, slot_keys[slot_index],
                label_scale, label_scale, 0)

            var icon_sprite = is_undefined(slot) ? spr_empty : slot.icon
            var icon_scale_x = icon_size / sprite_get_width(icon_sprite)
            var icon_scale_y = icon_size / sprite_get_height(icon_sprite)

            draw_sprite_ext(icon_sprite, 0,
                slot_x + sprite_get_xoffset(icon_sprite) * icon_scale_x,
                icon_top + sprite_get_yoffset(icon_sprite) * icon_scale_y,
                icon_scale_x, icon_scale_y, 0, c_white, 1)

            if (!is_undefined(slot) and obj_player.ability_cooldowns[slot_index] > 0) {
                var cooldown_text = string_format(
                    obj_player.ability_cooldowns[slot_index] / room_speed, 1, 1
                )
                var cooldown_x = slot_x + icon_size / 2
                var cooldown_outline = 2 * ui_scale

                draw_set_halign(fa_center)
                draw_set_color(c_black)
                for (var outline_x = -1; outline_x <= 1; outline_x++) {
                    for (var outline_y = -1; outline_y <= 1; outline_y++) {
                        if (outline_x != 0 or outline_y != 0) {
                            draw_text_transformed(
                                cooldown_x + outline_x * cooldown_outline,
                                row_y + outline_y * cooldown_outline,
                                cooldown_text, label_scale, label_scale, 0
                            )
                        }
                    }
                }
                draw_set_color(c_white)
                draw_text_transformed(cooldown_x, row_y,
                    cooldown_text, label_scale, label_scale, 0)
            }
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
