var _dt = min(delta_time / 1000000, 0.05)

codec_frame += codec_fps * _dt
if (codec_frame >= 3) codec_frame -= 3

var _full = string_length(current_text)
var _step = (step_index < array_length(steps)) ? steps[step_index] : undefined
var _moving = keyboard_check(ord("W")) || keyboard_check(ord("A")) || keyboard_check(ord("S")) || keyboard_check(ord("D")) || keyboard_check(vk_up) || keyboard_check(vk_down) || keyboard_check(vk_left) || keyboard_check(vk_right)
var _ok   = false
var _prev = floor(shown_chars)
var _now  = _prev
var _ch   = ""
var _snd  = -1

// The skip button uses room coordinates, like this object's Draw event.
if (phase != "fading" and phase != "done"
    and mouse_check_button_pressed(mb_left)
    and point_in_rectangle(mouse_x, mouse_y,
        room_width - 240, 32, room_width - 32, 88)) {
    audio_sound_gain(tutorial_music, 0, fade_time * 1000)
    phase = "fading"
}

switch (phase) {
    case "slide_in":
        panel_t = min(panel_t + _dt / 0.45, 1)
        if (panel_t >= 1) begin_step()
        break

    case "typing":
        shown_chars = min(shown_chars + type_speed * _dt, _full)
        if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) shown_chars = _full
        _now = floor(shown_chars)
        if (_now > _prev && _now - last_blip >= blip_every) {
            _ch = string_char_at(current_text, _now)
            if (_ch != " " && _ch != "\n") {
                _snd = audio_play_sound(snd_typing, 5, false)
                audio_sound_pitch(_snd, random_range(0.9, 1.12))
                last_blip = _now
            }
        }
        if (shown_chars >= _full) phase = "waiting"
        break

    case "waiting":
        if (_step.wait == "time") {
            hold_timer += _dt
            _ok = (hold_timer >= _step.hold)
        }
        else if (_step.wait == "move") {
            if (_moving) move_time += _dt
            _ok = (move_time >= move_needed)
        }
        else if (_step.wait == "click") {
            _ok = mouse_check_button_pressed(mb_left)
        }
        if (_ok) {
            linger_timer = 0
            phase = "linger"
        }
        break

    case "linger":
        linger_timer += _dt
        if (linger_timer >= _step.linger) {
            step_index++
            if (step_index >= array_length(steps)) phase = "slide_out"
            else begin_step()
        }
        break

    case "slide_out":
        panel_t = max(panel_t - _dt / 0.45, 0)
        if (panel_t <= 0) {
            audio_sound_gain(tutorial_music, 0, fade_time * 1000)
            phase = "fading"
        }
        break

    case "fading":
        fade_alpha = min(fade_alpha + _dt / fade_time, 1)
        if (fade_alpha >= 1) {
            audio_stop_sound(tutorial_music)
            with (all) {
                if (id != other.id) instance_destroy()
            }
            instance_create_depth(0, 0, -100000, obj_fade_in)
            training_done = true
            phase = "done"
            room_goto(Combat)
        }
        break
}
