/// @description Player vs enemy

if (current_radius > other.enemy_radius) {
    // PLAYER EATS ENEMY
    var points_gained = other.enemy_radius * 2;
    current_radius += floor(other.enemy_radius / 4);
    player_score += points_gained;
    
    // DEBUG
    show_debug_message("ATE ENEMY - Score: " + string(player_score) + " (+" + string(points_gained) + ")");
    
    // Scale the sprite
    image_xscale = (current_radius * 2) / sprite_width_original;
    image_yscale = (current_radius * 2) / sprite_height_original;
    
    flash = 5;
    instance_destroy(other);
    
    if (instance_exists(oGameController)) {
        with (oGameController) screen_shake = 4;
    }
} else {
    // ENEMY HITS PLAYER
    if (rewind_cooldown <= 0) {
        if (instance_exists(oGameController)) {
            // DON'T destroy player here
            // Just set game over
            oGameController.game_over = true;
            show_debug_message("PLAYER DIED - Score before death: " + string(player_score));
            
            // Optional: Make player invisible but don't destroy
            visible = false;
        }
    }
}