/// Configure GUI coordinates to match the game's 1920x1080 rooms.
function scr_workshop_ui_init() {
    display_set_gui_size(1920, 1080)
}


/// Hide persistent combat characters outside the Combat room.
function scr_workshop_ui_sync_visibility() {
    var in_combat_room = (room == Combat)

    if (instance_exists(obj_player)) {
        obj_player.visible = in_combat_room
    }
    if (instance_exists(obj_turret)) {
        obj_turret.visible = in_combat_room
    }
}


/// Return the horizontal center of one workshop offer card.
function scr_workshop_card_x(_width, _index) {
    return _width * (0.27 + 0.23 * _index)
}

/// Use one scale for the card sprite, icon placement, and click bounds.
function scr_workshop_card_scale(_width, _height) {
    return 5 * min(_width / 1920, _height / 1080)
}

/// Create one sprite card and icon for each current workshop offer.
function scr_workshop_ui_refresh() {
    with (obj_workshop_icon) {
        instance_destroy()
    }
    with (obj_workshop_card) {
        instance_destroy()
    }

    if (room != Workshop or global.game_state != GameState.WORKSHOP) {
        return
    }

    var card_scale = scr_workshop_card_scale(room_width, room_height)
    var card_y = room_height / 2
    var offer_count = min(array_length(global.workshop_options), 3)

    for (var i = 0; i < offer_count; i++) {
        var card_x = scr_workshop_card_x(room_width, i)
        var card = instance_create_layer(
            card_x, card_y, "Instances", obj_workshop_card
        )
        card.image_xscale = card_scale
        card.image_yscale = card_scale

        var offer = global.workshop_options[i]
        var icon_sprite = offer.icon

        if (icon_sprite != spr_empty) {
            var icon = instance_create_layer(
                card_x, card_y - 15 * card_scale
                    + 8 * min(room_width / 1920, room_height / 1080),
                "UI", obj_workshop_icon
            )
            icon.sprite_index = icon_sprite
            // Scale the displayed icon independently from its source sprite.
            icon.image_xscale = 0.9 * card_scale
            icon.image_yscale = 0.9 * card_scale
        }
    }
}

/// Return the offer index under a GUI-space mouse position, or -1.
function scr_workshop_card_at(_mouse_x, _mouse_y, _width, _height) {
    var card_scale = scr_workshop_card_scale(_width, _height)
    var half_width = 32 * card_scale
    var half_height = 56.5 * card_scale
    var center_y = _height / 2

    for (var i = 0; i < min(array_length(global.workshop_options), 3); i++) {
        var center_x = scr_workshop_card_x(_width, i)

        if (_mouse_x >= center_x - half_width
            and _mouse_x <= center_x + half_width
            and _mouse_y >= center_y - half_height
            and _mouse_y <= center_y + half_height) {
            return i
        }
    }

    return -1
}


/// Update Workshop card instances, selection, equipping, and menu actions.
/// Returns 0 for no action, 1 to continue to combat, or 2 to restart.
function scr_workshop_ui_step() {
    if (room != Workshop or global.game_state != GameState.WORKSHOP) {
        return 0
    }

    if (instance_number(obj_workshop_card) == 0
        and array_length(global.workshop_options) > 0) {
        scr_workshop_ui_refresh()
    }

    var choice = -1

    if (keyboard_check_pressed(ord("1"))) {
        choice = 0
    } else if (keyboard_check_pressed(ord("2"))) {
        choice = 1
    } else if (keyboard_check_pressed(ord("3"))) {
        choice = 2
    } else if (!global.workshop_needs_slot
        and mouse_check_button_pressed(mb_left)
        and array_length(global.workshop_options) > 0) {
        choice = scr_workshop_card_at(
            device_mouse_x_to_gui(0),
            device_mouse_y_to_gui(0),
            display_get_gui_width(),
            display_get_gui_height()
        )
    }

    if (choice >= 0 and choice < array_length(global.workshop_options)) {
        if (!global.workshop_needs_slot) {
            var empty_slot = scr_ability_first_empty(obj_player)

            if (empty_slot >= 0) {
                scr_ability_equip(obj_player, empty_slot + 1,
                    global.workshop_options[choice].id)
                global.workshop_options = []
                scr_workshop_ui_refresh()
            } else {
                global.workshop_pending_choice = choice
                global.workshop_needs_slot = true
            }
        } else if (global.workshop_pending_choice >= 0
            and global.workshop_pending_choice
                < array_length(global.workshop_options)) {
            var selected_ability = global.workshop_options[
                global.workshop_pending_choice
            ]
            scr_ability_equip(obj_player, choice + 1, selected_ability.id)
            global.workshop_needs_slot = false
            global.workshop_options = []
            scr_workshop_ui_refresh()
        }
    }

    if (keyboard_check_pressed(vk_enter)
        and array_length(global.workshop_options) == 0) {
        return 1
    }

    if (keyboard_check_pressed(ord("R"))) {
        return 2
    }

    return 0
}


/// Draw all Workshop copy and prompts in GUI coordinates.
function scr_workshop_ui_draw() {
    var gui_width = display_get_gui_width()
    var gui_height = display_get_gui_height()
    var center_x = gui_width / 2
    var center_y = gui_height / 2
    var ui_scale = clamp(min(gui_width / 1920, gui_height / 1080), 0.65, 1)
    var screen_margin = max(24, 36 * ui_scale)
    var workshop_text_offset = 16 * ui_scale

    draw_set_font(fnt_pixel)
    draw_set_halign(fa_center)
    draw_set_valign(fa_top)
    draw_set_alpha(1)

    var title_text = "WAVE " + string(global.wave_number) + " CLEARED"
    var title_y = screen_margin + 20 * ui_scale
    var title_scale = min(1.25 * ui_scale,
        (gui_width - 2 * screen_margin) / string_width(title_text))
    var title_outline = 3 * ui_scale

    draw_set_color(c_black)
    for (var outline_x = -1; outline_x <= 1; outline_x++) {
        for (var outline_y = -1; outline_y <= 1; outline_y++) {
            if (outline_x != 0 or outline_y != 0) {
                draw_text_transformed(
                    center_x + outline_x * title_outline,
                    title_y + outline_y * title_outline,
                    title_text, title_scale, title_scale, 0
                )
            }
        }
    }

    draw_set_color(c_white)
    draw_text_transformed(center_x, title_y,
        title_text, title_scale, title_scale, 0)

    var workshop_heading = ""
    if (global.workshop_needs_slot) {
        var pending_ability = global.workshop_options[
            global.workshop_pending_choice
        ]
        workshop_heading = "Replace a slot with " + pending_ability.name
            + " (press 1, 2, or 3)"
        draw_set_color(c_yellow)
    } else if (array_length(global.workshop_options) > 0) {
        workshop_heading = "Choose a blueprint - click a card or press 1, 2, or 3"
        draw_set_color(c_white)
    }

    if (workshop_heading != "") {
        var heading_width = gui_width - 2 * screen_margin
        var heading_scale = min(0.82 * ui_scale,
            heading_width / string_width(workshop_heading))
        draw_text_transformed(center_x,
            screen_margin + 78 * ui_scale + workshop_text_offset,
            workshop_heading, heading_scale, heading_scale, 0)
    }

    if (array_length(global.workshop_options) > 0) {
        var card_scale = scr_workshop_card_scale(gui_width, gui_height)
        var card_center_y = gui_height / 2
        var title_width = 48 * card_scale
        var description_width = 48 * card_scale

        draw_set_valign(fa_middle)
        for (var option_index = 0;
            option_index < min(array_length(global.workshop_options), 3);
            option_index++) {
            var option = global.workshop_options[option_index]
            var card_center_x = scr_workshop_card_x(gui_width, option_index)
            var card_title = string(option_index + 1) + ". " + option.name
                + " [" + string_upper(option.type) + "]"
            var title_scale = min(0.7,
                title_width / string_width(card_title))
            var description_scale = min(0.5,
                description_width / string_width(option.description))

            draw_set_color(c_white)
            draw_text_transformed(card_center_x,
                card_center_y - 49 * card_scale + workshop_text_offset,
                card_title, title_scale, title_scale, 0)
            draw_set_color(c_dkgray)
            draw_text_transformed(card_center_x,
                card_center_y + 16 * card_scale + workshop_text_offset,
                option.description, description_scale,
                description_scale, 0)
        }
    } else {
        var continue_text = "Press ENTER to start the next wave"
        var continue_scale = min(0.82 * ui_scale,
            (gui_width - 2 * screen_margin) / string_width(continue_text))
        draw_set_color(c_white)
        draw_text_transformed(center_x, center_y + 8 * ui_scale,
            "Blueprint equipped", 0.9 * ui_scale, 0.9 * ui_scale, 0)
        draw_text_transformed(center_x,
            center_y - 100 * ui_scale + 8 * ui_scale,
            continue_text, continue_scale, continue_scale, 0)
    }

    draw_set_color(c_white)
    draw_text_transformed(center_x, gui_height - screen_margin
        - 28 * ui_scale + 8 * ui_scale, "Press R to restart",
        0.65 * ui_scale, 0.65 * ui_scale, 0)

    draw_set_alpha(1)
    draw_set_halign(fa_left)
    draw_set_valign(fa_top)
}
