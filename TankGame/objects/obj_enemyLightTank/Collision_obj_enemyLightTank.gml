if (id < other.id) {
    var push_dir = point_direction(other.x, other.y, x, y);
    x += lengthdir_x(1, push_dir);
    y += lengthdir_y(1, push_dir);
    other.x -= lengthdir_x(1, push_dir);
    other.y -= lengthdir_y(1, push_dir);
}