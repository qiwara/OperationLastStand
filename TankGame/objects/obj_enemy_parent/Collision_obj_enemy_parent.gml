if (id < other.id) {
    // Split the correction between both tanks to avoid leaving a large gap.
    var total_push = max(max(abs(speed), abs(other.speed)), 2)
    var push_amount = min(total_push / 2, 2)
    var push_dir = point_direction(other.x, other.y, x, y)
    var push_x = lengthdir_x(push_amount, push_dir)
    var push_y = lengthdir_y(push_amount, push_dir)

    x += push_x
    y += push_y

    with (other) {
        x -= push_x
        y -= push_y
    }
}
