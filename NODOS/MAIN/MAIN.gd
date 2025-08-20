extends Node2D

## VARIABLE LOCAL DEL JUGADOR
var int_plane = 1

# Called when the node enters the scene tree for the first time.
func _ready():
	### RETIRAR LA ACCION DE PAUSA EN EL PROCESO DEL NODO
	if get_tree().paused == true:
		get_tree().paused = false
	##############################
	pass # Replace with function body.

## PROCESOS CONTINUO DEL JUEGO
func _process(delta):
	METODO_ANIMAR_FONDO_BACKGROUND()
	METODO_ELEGIR_AVIONETA()
	pass # Replace with function body.

### METODO PARA ANIMAR EL FONDO DE PANTALLA DEL NIVEL
func METODO_ANIMAR_FONDO_BACKGROUND():
	$Control_Background/Background_1.scroll_base_offset.x -= 0.5
	$Control_Background/Background_2.scroll_base_offset.x -= 0.6 
	#$Control_Background/Background_3.scroll_base_offset.x -= 0.5 
	#$Control_Background/Background_4.scroll_base_offset.x -= 0.1 
	#$Control_Background/Background_5.scroll_base_offset.x -= 0.1
	#$Control_Background/Background_6.scroll_base_offset.x -= 0.0 
	#$Control_Background/Background_7.scroll_base_offset.x -= 0.2
	pass # Replace with function body.

## METODO PARA ELEGIR LA AVIONETA
func METODO_ELEGIR_AVIONETA():
	# TEXTURA PARA CARGAR LA IMAGEN DE LA AVIONETA
	$Control_Personaje/Control_Nave/Elegir_Nave.texture = load("res://IMAGENES/Planes/SELECTOR/avion"+ str(int_plane) + ".png")
	# SABER CUAL AVION ES -- AZUL
	if int_plane == 1:
		Global.Estilos["Jugador"] = "Azul"
	# SABER CUAL AVION ES -- VERDE
	if int_plane == 2:
		Global.Estilos["Jugador"] = "Verde"
	# SABER CUAL AVION ES -- ROJ
	if int_plane == 3:
		Global.Estilos["Jugador"] = "Rojo"
	# SABER CUAL AVION ES -- AMARILLO
	if int_plane == 4:
		Global.Estilos["Jugador"] = "Amarillo"
	pass # Replace with function body.

# BOTON IZQUIERDO DEL SELECIONADOR DE LA AVIONETA
func _on_Button_Izq_pressed():
	# Restarle a la variable
	int_plane -= 1
	# Condicional 
	if int_plane <= 0:
		int_plane = 4
	pass # Replace with function body.

# BOTON DERECHO DEL SELECIONADOR DE LA AVIONETA
func _on_Button_Der_pressed():
	# Sumarle a la varible
	int_plane += 1
	# Condicional
	if int_plane > 4:
		int_plane = 1
	pass # Replace with function body.

# BOTON IR AL NIVEL 1
func _on_Button_Jugar_pressed():
	get_tree().change_scene("res://NODOS/NIVEL_1/Nivel_1.tscn")
	pass # Replace with function body.

# BOTON DE SALIR DEL JUEGO - HAY QUE VALIDAR
func _on_Boton_Salir_pressed():
	# OCULTAR
	$Control_Background.visible = false
	$Control_Montanas.visible = false
	$Control_Titulo.visible = false
	$Control_Subtitulos.visible = false
	$Control_Personaje.visible = false
	$Control_Buton_jugar.visible = false
	# HACER VISIBLE
	$Control_Salir_Juego.visible = true
	pass # Replace with function body.

# BOTON PARA VOLVER AL HOME
func _on_Button_Volver_pressed():
	# HACER VISIBLE
	$Control_Background.visible = true
	$Control_Montanas.visible = true
	$Control_Titulo.visible = true
	$Control_Subtitulos.visible = true
	$Control_Personaje.visible = true
	$Control_Buton_jugar.visible = true
	# OCULTAR
	$Control_Salir_Juego.visible = false
	pass # Replace with function body.

# BOTON SALIR DEL JUEGO DE TODO
func _on_Boton_Confirmar_pressed():
	get_tree().quit()
	pass # Replace with function body.



