// Draw the overlay for the current phase. State transitions and restart input
// are handled by the controller's Step event.
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fnt_pixel)

switch (global.game_state) {
    case GameState.WORKSHOP:
        // The shop is not implemented yet; this is the temporary wave-clear view.
        draw_set_color(c_green)
        draw_text_transformed(room_width / 2, (room_height / 2) - 100,
            "WAVE CLEARED", 2, 2, 0)
        draw_text_transformed(room_width / 2, room_height / 2,
            "Workshop coming soon", 2, 2, 0)
        draw_text_transformed(room_width / 2, (room_height / 2) + 100,
            "Press 'R' to restart", 2, 2, 0)
        break

    case GameState.GAME_OVER:
        // Show the loss screen after the player's tank is destroyed.
        draw_set_color(c_red)
        draw_text_transformed(room_width / 2, (room_height / 2) - 100,
            "YOU DIED", 2, 2, 0)
        draw_text_transformed(room_width / 2, (room_height / 2) + 100,
            "Press 'R' to restart", 2, 2, 0)
        break
}
