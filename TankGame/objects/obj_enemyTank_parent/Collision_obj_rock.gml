// Push enemy tanks away from rocks so they cannot stay embedded in them.
var push_amount = max(abs(speed), 2)
var push_dir = point_direction(other.x, other.y, x, y)
var push_x = lengthdir_x(push_amount, push_dir)
var push_y = lengthdir_y(push_amount, push_dir)

x += push_x
y += push_y
