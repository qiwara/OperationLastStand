var _dt = min(delta_time / 1000000, 0.05)

if (!fading && fade_alpha != fade_target) {
    fade_speed = 0.5
    fading = true
}

if (fading) {
    if (fade_alpha < fade_target) fade_alpha = min(fade_alpha + fade_speed * _dt, fade_target)
    else                          fade_alpha = max(fade_alpha - fade_speed * _dt, fade_target)

    if (fade_alpha == fade_target) {
        fading = false
        input_locked = false
        var _cb = fade_callback
        fade_callback = undefined
        if (!is_undefined(_cb)) _cb()
    }
}

current_buttons = state == "main" ? buttons : credits_buttons
current_x = state == "main" ? room_width / 2 : credits_back_x
current_y = state == "main" ? buttons_start_y : credits_back_y

if (input_locked) exit

var _count = array_length(current_buttons)

if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) {
    selected = (selected + 1) mod _count
}
if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) {
    selected = (selected - 1 + _count) mod _count
}

var i = 0
repeat (_count) {
    var _y = current_y + i * button_spacing
    if (point_in_rectangle(mouse_x, mouse_y, current_x - 100, _y - 20, current_x + 100, _y + 20)) {
        selected = i
        if (mouse_check_button_pressed(mb_left)) {
            current_buttons[i].action()
            exit
        }
    }
    i++
}

if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
    current_buttons[selected].action()
    exit
}

if (state == "credits" && keyboard_check_pressed(vk_escape)) {
    credits_buttons[0].action()
}