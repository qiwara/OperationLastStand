depth = -10000

codec_sprite = spr_intro
codec_frame  = 0
codec_fps    = 9

panel_width  = 576
unit         = panel_width / 192
sprite_scale = panel_width / sprite_get_width(codec_sprite)

header_x      = 72
header_y      = 13
header_right  = 168
dialog_x      = 67
dialog_y      = 29
dialog_right  = 176
dialog_bottom = 56

header_text  = "HEADQUARTERS"
header_color = make_color_rgb(47, 150, 80)
dialog_color = make_color_rgb(98, 217, 133)
depth = -10000

codec_sprite = spr_intro
codec_frame  = 0
codec_fps    = 9

panel_width  = 384
unit         = panel_width / 192
sprite_scale = panel_width / sprite_get_width(codec_sprite)

header_x      = 72
header_y      = 13
header_right  = 168
dialog_x      = 67
dialog_y      = 29
dialog_right  = 176
dialog_bottom = 56

header_text  = "HEADQUARTERS"
header_color = make_color_rgb(47, 150, 80)
dialog_color = make_color_rgb(98, 217, 133)
header_scale = 1
dialog_scale = 1
line_spacing = 1.25
type_speed   = 28

steps = [
    { text: "Welcome to the training grounds, commander", wait: "time", hold: 1.8, linger: 0 },
    { text: "Use WASD or arrow keys to move around", wait: "move", hold: 0, linger: 0.8 },
    { text: "Great job! Now onto the next part,", wait: "time", hold: 2, linger: 0 },
    { text: "Left click to shoot a bullet", wait: "click", hold: 0, linger: 0.8 },
    { text: "Fantastic job! You are ready for combat", wait: "time", hold: 2, linger: 0 },
    { text: "Good luck, commander", wait: "time", hold: 2, linger: 0 }
]
depth = -10000

codec_sprite = spr_intro
codec_frame  = 0
codec_fps    = 9

panel_width  = 576
unit         = panel_width / 192
sprite_scale = panel_width / sprite_get_width(codec_sprite)

header_x      = 72
header_y      = 13
header_right  = 168
dialog_x      = 67
dialog_y      = 29
dialog_right  = 176
dialog_bottom = 56

header_text  = "HEADQUARTERS"
header_color = make_color_rgb(47, 150, 80)
dialog_color = make_color_rgb(98, 217, 133)
header_scale = 1
dialog_scale = 1
line_spacing = 1.25
type_speed   = 28
blip_every   = 2
last_blip    = 0

steps = [
    { text: "Welcome to the training grounds, commander", wait: "time", hold: 1.8, linger: 0 },
    { text: "Use WASD or arrow keys to move around", wait: "move", hold: 0, linger: 0.8 },
    { text: "Great job! Now onto the next part,", wait: "time", hold: 2, linger: 0 },
    { text: "Left click to shoot a bullet", wait: "click", hold: 0, linger: 0.8 },
    { text: "Fantastic job! You are ready for combat", wait: "time", hold: 2, linger: 0 },
    { text: "Good luck, commander", wait: "time", hold: 2, linger: 0 }
]

step_index    = 0
phase         = "slide_in"
panel_t       = 0
current_text  = ""
shown_chars   = 0
hold_timer    = 0
move_time     = 0
move_needed   = 0.5
linger_timer  = 0
training_done = false

fade_alpha = 0
fade_time  = 1.8

text_scale        = 1
header_draw_scale = 1

tutorial_music = audio_play_sound(snd_tutorial, 1, true)
audio_sound_gain(tutorial_music, 0, 0)
audio_sound_gain(tutorial_music, 0.38, 2500)

wrap_text = function(_str, _maxw, _scale) {
    draw_set_font(fnt_pixel)
    var _out  = ""
    var _line = ""
    var _word = ""
    var _len  = string_length(_str)
    for (var c = 1; c <= _len + 1; c++) {
        var _ch = (c <= _len) ? string_char_at(_str, c) : " "
        if (_ch == " ") {
            var _try = (_line == "") ? _word : _line + " " + _word
            if (string_width(_try) * _scale > _maxw && _line != "") {
                _out += _line + "\n"
                _line = _word
            }
            else {
                _line = _try
            }
            _word = ""
        }
        else {
            _word += _ch
        }
    }
    _out += _line
    draw_set_font(-1)
    return _out
}

fit_dialog_scale = function() {
    draw_set_font(fnt_pixel)
    var _lh   = string_height("M")
    var _maxw = (dialog_right - dialog_x) * unit
    var _maxh = (dialog_bottom - dialog_y) * unit
    var _s    = dialog_scale
    repeat (60) {
        var _fits = true
        for (var k = 0; k < array_length(steps); k++) {
            var _w = wrap_text(steps[k].text, _maxw, _s)
            var _lines = string_count("\n", _w) + 1
            var _h = ((_lines - 1) * line_spacing + 1) * _lh * _s
            if (_h > _maxh) _fits = false
        }
        if (_fits) break
        _s *= 0.92
    }
    draw_set_font(-1)
    return _s
}

begin_step = function() {
    current_text = wrap_text(steps[step_index].text, (dialog_right - dialog_x) * unit, text_scale)
    shown_chars  = 0
    last_blip    = 0
    hold_timer   = 0
    move_time    = 0
    linger_timer = 0
    phase        = "typing"
}

draw_set_font(fnt_pixel)
var _hlh = string_height("M")
var _hw  = string_width(header_text)
draw_set_font(-1)
header_draw_scale = min(header_scale, (10 * unit) / _hlh, ((header_right - header_x) * unit) / _hw)

text_scale = fit_dialog_scale()
