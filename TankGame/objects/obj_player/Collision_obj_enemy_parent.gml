// Push both tanks apart when the player hits an enemy tank.
// Split the correction between both tanks to avoid leaving a large gap.
var total_push = max(max(abs(speed), abs(other.speed)), 2)
var push_amount = min(total_push / 2, 2)
var push_direction = point_direction(other.x, other.y, x, y)
var push_x = lengthdir_x(push_amount, push_direction)
var push_y = lengthdir_y(push_amount, push_direction)

x += push_x
y += push_y

with (other) {
    x -= push_x
    y -= push_y
}
