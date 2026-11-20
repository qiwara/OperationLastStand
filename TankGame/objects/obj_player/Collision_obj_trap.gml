// Push the player away from rocks, using enough force to undo this frame's move.
var push_amount = max(abs(speed), 2)
var push_direction = point_direction(other.x, other.y, x, y)
var push_x = lengthdir_x(push_amount, push_direction)
var push_y = lengthdir_y(push_amount, push_direction)

x += push_x
y += push_y
