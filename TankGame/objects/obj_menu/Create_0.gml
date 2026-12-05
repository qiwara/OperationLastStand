state = "main"
selected = 0
window_set_fullscreen(true)

title_text = "Operation Last Stand"
title_scale = 1.5
credits_title_scale = 1.5

credits_text = "Created by We Tried\nLead Producer: Derek Wang\nDesigner: Qi Ye\nProgrammer: Gavin Bates\nArt: Dustin Ray\nMusic: Dustin Ray"

fade_alpha    = 1
fade_target   = 0
fade_speed    = 0
fade_callback = undefined
fading        = false
input_locked  = true

start_fade = function(_target, _seconds, _callback = undefined) {
    fade_target   = _target
    fade_speed    = abs(_target - fade_alpha) / max(_seconds, 0.001)
    fade_callback = _callback
    fading        = true
    input_locked  = true
}

music_id = audio_play_sound(snd_mainmenu, 1, true)
audio_sound_gain(music_id, 0, 0)
audio_sound_gain(music_id, 0.46, 4000)

action_play = function() {
    audio_sound_gain(music_id, 0, 3000)
    start_fade(1, 3, function() {
        audio_stop_sound(music_id)
        room_goto(Training)
    })
}

action_credits = function() {
    start_fade(1, 0.25, function() {
        state = "credits"
        selected = 0
        start_fade(0, 0.25)
    })
}

action_exit = function() {
    audio_sound_gain(music_id, 0, 800)
    start_fade(1, 0.8, function() {
        game_end()
    })
}

action_back = function() {
    start_fade(1, 0.25, function() {
        state = "main"
        selected = 1
        start_fade(0, 0.25)
    })
}

buttons = [
    { label: "Play", action: action_play },
    { label: "Credits", action: action_credits },
    { label: "Exit", action: action_exit }
]

credits_buttons = [
    { label: "Back", action: action_back }
]

current_buttons = buttons
current_x = room_width / 2
current_y = room_height * 0.55

button_spacing = 100
title_y = room_height * 0.25
buttons_start_y = room_height * 0.55

credits_title_y      = room_height * 0.2
credits_text_y       = room_height * 0.34
credits_line_spacing = 1.6
credits_wrap_width   = room_width * 0.7
credits_back_x       = room_width * 0.08
credits_back_y       = room_height * 0.07

start_fade(0, 2.5)
input_locked = false
