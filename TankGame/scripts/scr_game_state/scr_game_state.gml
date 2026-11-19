/// Names the phases that control which gameplay updates are active.
enum GameState {
    COMBAT,     // Player and enemy actions are active.
    WORKSHOP,   // Combat is paused while the player chooses upgrades.
    GAME_OVER   // Combat is paused after the player's tank is destroyed.
}
