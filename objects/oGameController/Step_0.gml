/// @description Game controller step

// ----- GAME OVER HANDLING -----
if (game_over) {
    // Only create game over screen once
    if (!instance_exists(oGameOver)) {
        // Freeze all movement
        instance_deactivate_all(true);
        
        // Create game over screen
        instance_create_layer(room_width/2, room_height/2, "Instances", oGameOver);
        
        // Reactivate game controller so it still exists
        instance_activate_object(oGameController);
    }
    exit; // Don't run rest of step
}

// ----- SCREEN SHAKE -----
if (screen_shake > 0) {
    screen_shake--;
    camera_set_view_pos(view_camera[0], random(4)-2, random(4)-2);
} else {
    camera_set_view_pos(view_camera[0], 0, 0);
}

// ----- SPAWN FOOD -----
food_timer--;
if (food_timer <= 0) {
    for (var i = 0; i < 10; i++) {
        var fx = irandom_range(50, room_width-50);
        var fy = irandom_range(50, room_height-50);
        
        // Check not in wall and not on player
        if (!position_meeting(fx, fy, oTile) && 
            (!instance_exists(oPlayer) || point_distance(fx, fy, oPlayer.x, oPlayer.y) > 50)) {
            
            instance_create_layer(fx, fy, "Instances", choose(oFood_1, oFood_2));
            break;
        }
    }
    food_timer = irandom_range(40, 70);
}

// ----- SPAWN ENEMIES -----
enemy_timer--;
if (enemy_timer <= 0) {
    var type;
    var r = irandom(100);
    
    if (difficulty == 1) type = oEnemy_1;
    else if (difficulty == 2) {
        if (r < 70) type = oEnemy_1;
        else type = oEnemy_2;
    }
    else if (difficulty == 3) {
        if (r < 50) type = oEnemy_1;
        else if (r < 80) type = oEnemy_2;
        else type = oEnemy_3;
    }
    else {
        if (r < 40) type = oEnemy_1;
        else if (r < 70) type = oEnemy_2;
        else if (r < 90) type = oEnemy_3;
        else type = oEnemy_4;
    }
    
    // Try to spawn at edge
    for (var i = 0; i < 5; i++) {
        var side = irandom(3);
        var sx, sy;
        
        switch (side) {
            case 0: sx = irandom_range(50, room_width-50); sy = 20; break;
            case 1: sx = room_width-20; sy = irandom_range(50, room_height-50); break;
            case 2: sx = irandom_range(50, room_width-50); sy = room_height-20; break;
            case 3: sx = 20; sy = irandom_range(50, room_height-50); break;
        }
        
        // CRITICAL: Don't spawn on player!
        if (!position_meeting(sx, sy, oTile) && 
            (!instance_exists(oPlayer) || point_distance(sx, sy, oPlayer.x, oPlayer.y) > 80)) {
            
            instance_create_layer(sx, sy, "Instances", type);
            enemies_spawned++;
            
            if (enemies_spawned mod 5 == 0 && difficulty < 5) {
                difficulty++;
            }
            break;
        }
    }
    
    enemy_timer = max(50, 90 - difficulty * 5);
}

// Game over handling
if (game_over) {
    // Store final score BEFORE anything is destroyed
    if (instance_exists(oPlayer)) {
        final_score = oPlayer.player_score;
        show_debug_message("GAME OVER - Stored final score: " + string(final_score));
    }
    
    if (!instance_exists(oGameOver)) {
        // Deactivate all game objects
        instance_deactivate_all(true);
        
        // Create game over screen - pass the score to it
        with (instance_create_layer(room_width/2, room_height/2, "Instances", oGameOver)) {
            final_score = other.final_score;  // Pass the stored score
        }
        
        // Reactivate this controller
        instance_activate_object(oGameController);
    }
    exit;
}