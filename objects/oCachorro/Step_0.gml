x += vel_x;

// limites do movimento
if (x >= 400) {
    vel_x = -vel_x;
    image_xscale = -1; // vira o sprite para a esquerda
}

if (x <= 0) {
    vel_x = -vel_x;
    image_xscale = 1; // vira o sprite para a direita
}
