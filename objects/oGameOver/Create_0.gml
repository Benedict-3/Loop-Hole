/// @description Game over screen - receives score from controller

// These values will be set by the controller before creation
final_score = 0;  // Default, will be overridden
new_record = false;
best_score_display = 0;

show_debug_message("=== GAME OVER CREATED ===");
show_debug_message("Received final_score = " + string(final_score));

// Check game controller for best score
if (instance_exists(oGameController)) {
    show_debug_message("Found game controller");
    show_debug_message("GameController.best_score = " + string(oGameController.best_score));
    
    best_score_display = oGameController.best_score;
    
    // Compare and save if new record
    if (final_score > oGameController.best_score) {
        show_debug_message("NEW RECORD! " + string(final_score) + " > " + string(oGameController.best_score));
        
        oGameController.best_score = final_score;
        
        // Save to file
        var f = file_text_open_write("best_score.dat");
        if (f >= 0) {
            file_text_write_real(f, final_score);
            file_text_close(f);
            show_debug_message("SUCCESS: Saved " + string(final_score) + " to best_score.dat");
            new_record = true;
        } else {
            show_debug_message("ERROR: Could not open file for writing!");
            new_record = false;
        }
    } else {
        show_debug_message("No new record: " + string(final_score) + " <= " + string(oGameController.best_score));
        new_record = false;
    }
} else {
    show_debug_message("ERROR: No game controller found!");
    best_score_display = 0;
    new_record = false;
}

// Fade in
alpha = 0;
fade_speed = 0.05;

show_debug_message("Final values - Score: " + string(final_score) + 
                   ", Best: " + string(best_score_display) + 
                   ", New Record: " + string(new_record));
show_debug_message("=========================");