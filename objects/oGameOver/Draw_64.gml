/// @description Draw game over screen

// Dark overlay with fade
draw_set_color(c_black);
draw_set_alpha(alpha * 0.8);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1);

// Center all text
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Only draw text when faded in enough
if (alpha > 0.3) {
    // Game Over title
    draw_set_font(-1);
    draw_set_color(c_red);
    draw_text(room_width/2, room_height/2 - 60, "GAME OVER");
    
    // Final score
    draw_set_color(c_white);
    draw_text(room_width/2, room_height/2 - 20, "YOUR SCORE: " + string(final_score));
    
    // Best score or new record
    if (new_record) {
        draw_set_color(c_yellow);
        draw_text(room_width/2, room_height/2 + 10, "NEW RECORD!");
        draw_set_color(c_yellow);
        draw_text(room_width/2, room_height/2 + 35, "BEST: " + string(final_score));
    } else {
        draw_set_color(c_white);
        draw_text(room_width/2, room_height/2 + 10, "BEST SCORE: " + string(best_score_display));
    }
    
    // Restart instruction
    if (alpha >= 0.8) {
        if (floor(current_time / 500) mod 2 == 0) {
            draw_set_color(c_gray);
            draw_text(room_width/2, room_height/2 + 80, "PRESS SPACE TO RESTART");
        }
    }
}

// Reset alignment
draw_set_halign(fa_left);
draw_set_valign(fa_top);