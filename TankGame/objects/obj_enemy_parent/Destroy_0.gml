audio_play_sound(enemy_explosion, 3, false)

if (hp <= 0 and instance_exists(obj_player) and obj_player.has_lifesteal) {
    with (obj_player) {
        kill_count += 1

        if (kill_count >= lifesteal_kills_needed) {
            kill_count = 0
            hp = min(hp + lifesteal_heal, maxHp)
        }
    }
}
