/// @description Fade in and wait for restart

// Fade in
if (alpha < 1) {
    alpha += fade_speed;
    if (alpha > 1) alpha = 1;
}

// Press space to restart
if (keyboard_check_pressed(vk_space)) {
    show_debug_message("Restarting game...");
    room_restart();
}