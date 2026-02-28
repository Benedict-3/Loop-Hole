/// @description Movement with proper sprite orientation

// Stop if game over
if (instance_exists(oGameController) && oGameController.game_over) exit;

// ----- MOVEMENT INPUT -----
var move_x = keyboard_check(vk_right) - keyboard_check(vk_left);
var move_y = keyboard_check(vk_down) - keyboard_check(vk_up);

// ----- SPRITE ORIENTATION (Flipping and Rotation) -----
if (move_x != 0 || move_y != 0) {
    
    // Store current scale magnitude
    var xscale_mag = abs(image_xscale);
    var yscale_mag = abs(image_yscale);
    
    // HORIZONTAL MOVEMENT (Left/Right) - FLIP
    if (move_x != 0) {
        // Moving right = positive scale, Moving left = negative scale
        image_xscale = xscale_mag * sign(move_x);
        
        // When moving horizontally only, reset rotation
        if (move_y == 0) {
            image_angle = 0;
        }
    }
    
    // VERTICAL MOVEMENT (Up/Down) - ROTATE
    if (move_y != 0) {
        // Moving up = 90 degrees, Moving down = 270 degrees (-90)
        if (move_y < 0) {  // Up
            image_angle = 90;
        } else {  // Down
            image_angle = 270;
        }
        
        // When moving vertically only, ensure sprite isn't flipped
        if (move_x == 0) {
            image_xscale = xscale_mag;  // Face right (no flip)
        }
    }
    
    // DIAGONAL MOVEMENT (both directions)
    if (move_x != 0 && move_y != 0) {
        // Keep the horizontal flip from above
        // Keep the rotation from above
        // This creates proper diagonal orientation
    }
}

// ----- NORMALIZE DIAGONAL MOVEMENT -----
if (move_x != 0 || move_y != 0) {
    var len = sqrt(move_x * move_x + move_y * move_y);
    move_x /= len;
    move_y /= len;
}

// Save position before moving
var old_x = x;
var old_y = y;

// Apply movement
x += move_x * move_speed;
y += move_y * move_speed;

// Wall collision (oTile)
if (place_meeting(x, y, oTile)) {
    x = old_x;
    y = old_y;
}

// Keep in room bounds
x = clamp(x, current_radius + 5, room_width - current_radius - 5);
y = clamp(y, current_radius + 5, room_height - current_radius - 5);

// ----- REWIND SYSTEM -----
history_x[history_index] = x;
history_y[history_index] = y;
history_index = (history_index + 1) % 180;

if (rewind_cooldown > 0) rewind_cooldown--;

if (keyboard_check_pressed(ord("R")) && rewind_cooldown <= 0) {
    var target = (history_index - 90 + 180) % 180;
    x = history_x[target];
    y = history_y[target];
    rewind_cooldown = rewind_max;
    
    if (instance_exists(oGameController)) {
        with (oGameController) screen_shake = 8;
    }
}

// Flash timer
if (flash > 0) flash--;