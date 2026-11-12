if (id < other.id) {
    var push_dir = point_direction(other.x, other.y, x, y)
    var push_x = lengthdir_x(push_amount, push_dir)
    var push_y = lengthdir_y(push_amount, push_dir)

    if (!place_meeting(x + push_x, y + push_y, obj_block)) {
        x += push_x
        y += push_y
    }

    with (other) {
        if (!place_meeting(x - push_x, y - push_y, obj_block)) {
            x -= push_x
            y -= push_y
        }
    }
}