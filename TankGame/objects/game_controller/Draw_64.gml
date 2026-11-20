// Draw the overlay for the current phase. State transitions and restart input
// are handled by the controller's Step event.
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fnt_pixel)

if (global.game_state == GameState.COMBAT) {
    var enemies_remaining = global.wave_enemy_total
        - global.wave_spawned + instance_number(obj_enemyTank_parent)
    draw_set_halign(fa_center)
    draw_set_valign(fa_top)
    draw_set_color(c_white)
    var hud_center_x = display_get_gui_width() / 2
    draw_text_transformed(hud_center_x, 24,
        "WAVE " + string(global.wave_number),
        1, 1, 0)
    draw_text_transformed(hud_center_x, 100,
        "ENEMIES LEFT: " + string(enemies_remaining),
        0.3, 0.3, 0)
    draw_set_halign(fa_center)
    draw_set_valign(fa_middle)
}

switch (global.game_state) {
    case GameState.WORKSHOP:
        // The shop is not implemented yet; show wave completion and continue.
        draw_set_color(c_green)
        draw_text_transformed(room_width / 2, (room_height / 2) - 100,
            "WAVE " + string(global.wave_number) + " CLEARED", 2, 2, 0)
        draw_text_transformed(room_width / 2, room_height / 2,
            "Workshop coming soon", 2, 2, 0)
        draw_text_transformed(room_width / 2, (room_height / 2) + 100,
            "Press ENTER for next wave", 1.5, 1.5, 0)
        draw_text_transformed(room_width / 2, (room_height / 2) + 170,
            "Press 'R' to restart", 1.2, 1.2, 0)
        break

    case GameState.GAME_OVER:
        // Show the loss screen after the player's tank is destroyed.
        draw_set_color(c_red)
        draw_text_transformed(room_width / 2, (room_height / 2) - 100,
            "YOU DIED", 2, 2, 0)
        draw_text_transformed(room_width / 2, room_height / 2,
            "Waves survived: " + string(global.wave_number - 1), 1.5, 1.5, 0)
        draw_text_transformed(room_width / 2, (room_height / 2) + 100,
            "Press 'R' to restart", 1.5, 1.5, 0)
        break
}
