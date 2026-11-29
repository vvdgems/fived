function cutWait(seconds){
    // Increment timer by the time passed since the last frame (in seconds)
    timer += delta_time / 1000000;

    // Check if enough time has passed
    if (timer >= seconds) {
        timer = 0;        // Reset the timer for future wait actions
        cutEndAction();   // Move to the next cutscene node
    }
}