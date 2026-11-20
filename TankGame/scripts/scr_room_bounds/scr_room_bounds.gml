/// @function scr_keep_tank_in_room(_tank)
/// @description Keeps a tank inside the room and blocks movement through edges.
/// @param {Id.Instance} _tank The tank instance to constrain.
function scr_keep_tank_in_room(_tank) {
    var sprite_half_width = sprite_get_width(_tank.sprite_index)
        * abs(_tank.image_xscale) / 4
    var sprite_half_height = sprite_get_height(_tank.sprite_index)
        * abs(_tank.image_yscale) / 4
    // Use the sprite's diagonal so the hull and rotating turret stay inside.
    var edge_margin = sqrt(
        sqr(sprite_half_width) + sqr(sprite_half_height)
    )

    _tank.x = clamp(_tank.x, edge_margin, room_width - edge_margin)
    _tank.y = clamp(_tank.y, edge_margin, room_height - edge_margin)

    var next_x = _tank.x + lengthdir_x(_tank.speed, _tank.direction)
    var next_y = _tank.y + lengthdir_y(_tank.speed, _tank.direction)

    if (next_x < edge_margin
        or next_x > room_width - edge_margin
        or next_y < edge_margin
        or next_y > room_height - edge_margin) {
        _tank.speed = 0
    }
}