// ============================================================
// obj_paper_char : CREATE EVENT
// ============================================================
state = PAPER_STATE.IDLE;

// remember where we started so effects are offsets, not drift
base_x = x;
base_y = y;
base_xscale = image_xscale;

// shake settings
shake_amount = 2;       // max pixels offset per step

// bob (sine up/down) settings
bob_amp   = 8;          // pixels up/down
bob_speed = 0.1;        // radians per step
bob_timer = 0;

// spin settings (xscale spin like Paper Mario)
spin_speed = 0.08;      // radians per step (full flip = pi)
spin_angle = 0;
