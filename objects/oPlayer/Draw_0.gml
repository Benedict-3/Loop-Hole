/// @description Draw player

// Draw the scaled player sprite
draw_self();

// Rewind indicator
if (rewind_cooldown <= 0) {
    draw_set_color(c_blue);
    draw_set_alpha(0.5);
   // draw_circle(x, y, current_radius + 8, true);
    draw_set_alpha(1);
} else {
    var seconds = ceil(rewind_cooldown / 60);
    draw_set_color(c_blue);
    draw_text(x - 20, y - current_radius - 20, "R:" + string(seconds) + "s");
}

// DEBUG: Show collision radius (remove later)
// draw_set_color(c_red);
// draw_set_alpha(0.3);
// draw_circle(x, y, current_radius, true);
// draw_set_alpha(1);