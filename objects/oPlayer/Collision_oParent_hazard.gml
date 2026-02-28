/// @description Hazard kills player

if (rewind_cooldown <= 0) {
    if (instance_exists(oGameController)) {
        oGameController.game_over = true;
        show_debug_message("PLAYER DIED from hazard - Score: " + string(player_score));
        visible = false;
    }
}