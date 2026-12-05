draw_set_font(fnt_pixel)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_color(c_white)

if (state == "main") {
    draw_text_transformed(room_width / 2, title_y, title_text, title_scale, title_scale, 0)
}
else {
    draw_text_transformed(room_width / 2, credits_title_y, "CREDITS", credits_title_scale, credits_title_scale, 0)

    draw_set_valign(fa_top)
    draw_text_ext(room_width / 2, credits_text_y, credits_text, string_height("M") * credits_line_spacing, credits_wrap_width)
    draw_set_valign(fa_middle)
}

var i = 0
repeat (array_length(current_buttons)) {
    var _y = current_y + i * button_spacing

    if (i == selected) {
        draw_set_color(c_yellow)
        draw_text(current_x, _y, "> " + current_buttons[i].label + " <")
    }
    else {
        draw_set_color(c_white)
        draw_text(current_x, _y, current_buttons[i].label)
    }
    i++
}

if (fade_alpha > 0) {
    draw_set_alpha(fade_alpha)
    draw_set_color(c_black)
    draw_rectangle(0, 0, room_width, room_height, false)
    draw_set_alpha(1)
}

draw_set_font(-1)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_color(c_white)