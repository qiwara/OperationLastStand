if (fade_alpha > 0) {
    draw_set_alpha(fade_alpha)
    draw_set_color(c_black)
    draw_rectangle(0, 0, room_width, room_height, false)
    draw_set_alpha(1)
    draw_set_color(c_white)
}

if (panel_t <= 0) exit

var _pw = panel_width
var _ph = sprite_get_height(codec_sprite) * sprite_scale
var _m  = 7 * unit
var _ease = 1 - power(1 - panel_t, 3)
var _x = (room_width - _pw) / 2
var _y = room_height - _ph - _m + (1 - _ease) * (_ph + _m)

draw_sprite_ext(codec_sprite, floor(codec_frame), _x + sprite_get_xoffset(codec_sprite) * sprite_scale, _y + sprite_get_yoffset(codec_sprite) * sprite_scale, sprite_scale, sprite_scale, 0, c_white, 1)

draw_set_font(fnt_pixel)
draw_set_halign(fa_left)
draw_set_valign(fa_middle)
draw_set_color(header_color)
draw_text_transformed(_x + header_x * unit, _y + header_y * unit, header_text, header_draw_scale, header_draw_scale, 0)

if (phase != "slide_in") {
    draw_set_valign(fa_top)
    draw_set_color(dialog_color)

    var _typed = string_copy(current_text, 1, floor(shown_chars))
    var _tx    = _x + dialog_x * unit
    var _ly    = _y + dialog_y * unit
    var _step  = string_height("M") * text_scale * line_spacing
    var _p     = string_pos("\n", _typed)

    while (_p > 0) {
        draw_text_transformed(_tx, _ly, string_copy(_typed, 1, _p - 1), text_scale, text_scale, 0)
        _typed = string_delete(_typed, 1, _p)
        _ly += _step
        _p = string_pos("\n", _typed)
    }
    draw_text_transformed(_tx, _ly, _typed, text_scale, text_scale, 0)
}

draw_set_font(-1)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_color(c_white)