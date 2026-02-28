/// @description Enemy AI with facing direction

if (instance_exists(oGameController) && oGameController.game_over) exit;

var old_x = x;
var old_y = y;
var old_direction = move_direction;  // Store for facing calculation

// ----- DEFAULT: WANDER BEHAVIOR -----
change_dir_timer--;
if (change_dir_timer <= 0) {
    move_direction += irandom_range(45, 135) - 90;
    change_dir_timer = 60 + irandom(120);
}

// ----- CHECK FOR PLAYER -----
var player = instance_nearest(x, y, oPlayer);
if (instance_exists(player)) {
    var dist = point_distance(x, y, player.x, player.y);
    var player_size = player.current_radius;
    
    // Only react if player is within chase distance
    if (dist < chase_distance) {
        
        // ----- CHASE BEHAVIOR -----
        if (chase_when_bigger && enemy_radius > player_size) {
            move_direction = point_direction(x, y, player.x, player.y);
        }
        
        // ----- FLEE BEHAVIOR -----
        if (flee_from_player) {
            move_direction = point_direction(player.x, player.y, x, y);
        }
    }
}

// ----- MOVE -----
x += lengthdir_x(enemy_speed, move_direction);
y += lengthdir_y(enemy_speed, move_direction);

// ----- WALL COLLISION -----
if (place_meeting(x, y, oTile)) {
    x = old_x;
    y = old_y;
    move_direction += 180 + irandom_range(-30, 30);
}

// Keep in room bounds
x = clamp(x, enemy_radius + 5, room_width - enemy_radius - 5);
y = clamp(y, enemy_radius + 5, room_height - enemy_radius - 5);

// ----- MAKE ENEMY FACE MOVEMENT DIRECTION -----
// Smoothly rotate toward movement direction
var angle_diff = angle_difference(move_direction, facing_angle);
facing_angle += angle_diff * rotation_speed;

// Apply facing angle to sprite
image_angle = facing_angle;

// ----- PULSE EFFECT (optional) -----
if (pulse_glow) {
    var pulse = 1 + 0.05 * sin(current_time / 200);
    image_xscale = (enemy_radius * 2 / sprite_w) * pulse;
    image_yscale = (enemy_radius * 2 / sprite_h) * pulse;
}