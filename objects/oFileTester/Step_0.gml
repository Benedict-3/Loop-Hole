/// Step Event
if (keyboard_check_pressed(ord("F"))) {
    show_debug_message("=== FILE TEST ===");
    show_debug_message("Working directory: " + working_directory);
    show_debug_message("Program directory: " + program_directory);
    show_debug_message("Temporary directory: " + temp_directory);
    
    // Try to write a test file
    var f = file_text_open_write("test_write.txt");
    if (f >= 0) {
        file_text_write_string(f, "Test write successful!");
        file_text_close(f);
        show_debug_message("SUCCESS: Wrote test_write.txt");
    } else {
        show_debug_message("ERROR: Could not write test file");
    }
    
    // Check if best_score.dat exists
    if (file_exists("best_score.dat")) {
        show_debug_message("best_score.dat EXISTS");
        var f2 = file_text_open_read("best_score.dat");
        var content = file_text_read_real(f2);
        file_text_close(f2);
        show_debug_message("Content: " + string(content));
    } else {
        show_debug_message("best_score.dat DOES NOT EXIST");
    }
    
    show_debug_message("================");
}