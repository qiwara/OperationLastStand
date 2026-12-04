current_buttons = state == "main" ? buttons : credits_buttons
current_y = state == "main" ? buttons_start_y : credits_buttons_y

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
    if (point_in_rectangle(mouse_x, mouse_y, room_width / 2 - 100, _y - 20, room_width / 2 + 100, _y + 20)) {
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