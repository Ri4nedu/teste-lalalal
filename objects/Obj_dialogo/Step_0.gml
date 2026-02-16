if iniciar == false{
	Scr_textos();
	iniciar = true;
}

if mouse_check_button_pressed(mb_left){
	if pagina < array_length(texto) - 1{
		pagina++;
	}
	else {
		instance_destroy();
} 
}
	