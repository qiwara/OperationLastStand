var fade = life / life_max

draw_set_alpha(fade)
draw_line_width_colour(x, y, end_x, end_y, 4 + 14 * fade, c_aqua, c_aqua)
draw_line_width_colour(x, y, end_x, end_y, 1 + 4 * fade, c_white, c_white)
draw_set_alpha(1)
