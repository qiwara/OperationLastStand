draw_self()
draw_sprite_ext(spr_playerTurret, 0, x, y, image_xscale, image_yscale, turret_angle, image_blend, image_alpha)

if (plating_shield > 0) {
    draw_set_alpha(0.3 + 0.1 * dsin(current_time / 4))
    draw_circle_colour(x, y, sprite_width * 0.45, c_aqua, c_aqua, false)
    draw_set_alpha(1)
}
