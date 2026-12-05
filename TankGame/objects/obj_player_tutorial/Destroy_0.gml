// Destroy the attached turret only if its reference is still valid.
if (variable_instance_exists(id, "turret")) {
    if (instance_exists(turret)) {
        instance_destroy(turret)
    }
}

audio_play_sound(player_death_explosion, 1, false)
