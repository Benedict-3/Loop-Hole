/// @description UI

if (instance_exists(oPlayer)) {
    // Current score
    draw_set_color(c_white);
    draw_text(10, 10, "SCORE: " + string(oPlayer.player_score));
    
    // Best score
    draw_set_color(c_yellow);
    draw_text(10, 30, "BEST: " + string(best_score));
    
    // Player size
    draw_set_color(c_green);
    draw_text(10, 50, "SIZE: " + string(oPlayer.current_radius));
    
    // Debug info (optional - remove later)
    draw_set_color(c_gray);
    draw_text(10, 80, "Food timer: " + string(food_timer));
    draw_text(10, 100, "Enemy timer: " + string(enemy_timer));
}