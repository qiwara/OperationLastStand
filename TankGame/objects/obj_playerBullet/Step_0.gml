// Bullets are frozen between phases so they cannot hit anything under an
// intermission or game-over overlay.
if (global.game_state != GameState.COMBAT) {
    speed = 0
    exit
}

speed = bulletSpeed;

// Destroy projectiles before their next movement takes them outside the room.
var bullet_sprite_half_width = sprite_get_width(sprite_index)
    * abs(image_xscale) / 2
var bullet_sprite_half_height = sprite_get_height(sprite_index)
    * abs(image_yscale) / 2
var bullet_cosine = abs(dcos(image_angle))
var bullet_sine = abs(dsin(image_angle))
var bullet_half_width = bullet_cosine * bullet_sprite_half_width
    + bullet_sine * bullet_sprite_half_height
var bullet_half_height = bullet_sine * bullet_sprite_half_width
    + bullet_cosine * bullet_sprite_half_height
var next_x = x + lengthdir_x(speed, direction)
var next_y = y + lengthdir_y(speed, direction)

if (next_x <= bullet_half_width
    or next_x >= room_width - bullet_half_width
    or next_y <= bullet_half_height
    or next_y >= room_height - bullet_half_height) {
    instance_destroy()
    exit
}
