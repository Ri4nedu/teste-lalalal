// GRAVIDADE
ysp += 0.2;

// MOVIMENTO HORIZONTAL
xsp = 0;

// DIREITA
if (keyboard_check(vk_right)) {
    xsp = move_spd;
    facing = 1;
    sprite_index = RunR;
}

// ESQUERDA
else if (keyboard_check(vk_left)) {
    xsp = -move_spd;
    facing = -1;
    sprite_index = RunL;
}

// IDLE
else {
    sprite_index = Idle;
}

// PULO (somente no chão)
if (place_meeting(x, y + 1, oSolid)) {
    if (keyboard_check_pressed(vk_up)) {
        ysp = -jump_spd;
    }
}

// COLISÃO HORIZONTAL (pixel a pixel)
repeat abs(xsp) {
    if (!place_meeting(x + sign(xsp), y, oSolid))
        x += sign(xsp);
    else
        break;
}

// COLISÃO VERTICAL (pixel a pixel)
repeat abs(ysp) {
    if (!place_meeting(x, y + sign(ysp), oSolid))
        y += sign(ysp);
    else {
        ysp = 0;
        break;
    }
}
