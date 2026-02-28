/// @description Game controller with debug

game_over = false;
food_timer = 30;
enemy_timer = 90;
difficulty = 1;
enemies_spawned = 0;
screen_shake = 0;
frame_count = 0;

// Best score - initialize
best_score = 0;
show_debug_message("=== GAME CONTROLLER CREATED ===");

// Try to load best score
if (file_exists("best_score.dat")) {
    var f = file_text_open_read("best_score.dat");
    if (f >= 0) {
        best_score = file_text_read_real(f);
        file_text_close(f);
        show_debug_message("LOADED best score: " + string(best_score));
    } else {
        show_debug_message("ERROR: Could not open file for reading");
    }
} else {
    show_debug_message("No best_score.dat file found - will create when saving");
}

show_debug_message("Current best_score = " + string(best_score));
show_debug_message("================================");

// Add this at the end of your Create Event
final_score = 0;  // Will store player score when they die