extends CanvasLayer

### SEÑAL EN GODOT - INICIAR LA SEÑAL DEL JUEGO
signal SENAL_RESTABLECER_VARIABLES_GLOBALES

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	METODO_MOSTRAR_VIDAS_JUGADOR()
	pass # Replace with function body.

## METODO CARGAR VIDAS DEL JUGADOR
func METODO_MOSTRAR_VIDAS_JUGADOR():
	$Control_Vidas_Jugador/Label_Vidas_Jugador.text = str(Global.Vida_Jugador)
	pass # Replace with function body.

### ACTUALIZAR EL RELOJ DEL JUEGO
func ACTUALIZAR_RELOJ_JUEGO(reloj_juego):
	$Control_Tiempo_Juego/Label_Tiempo_Juego.text = str(reloj_juego)
	pass # Replace with function body.

## METODO ACTUALIZAR PUNTOS DEL JUEGO
func ACTUALIZAR_PUNTOS_JUEGO(Puntos):
	$Control_Puntos_Juego/Label_Puntos_Juego.text = str(Puntos)
	pass # Replace with function body.

## METODO ACTUALIZAR MEDALLAS DEL JUEGO
func ACTUALIZAR_MEDALLAS_JUEGO(Medallas):
	$Control_Medeallas/Label_Medallas_Juego.text = str(Medallas)
	pass # Replace with function body.

### BOTON DE PAUSA DEL JUEGO
func _on_Button_Activar_Pausa_pressed():
	$Control_Pausa_Activada/Control_Botones_Pausa/Button_Continuar.grab_focus()
	## CONDICIONAL SI ESTA PAUSADO O NO LO ESTA
	if get_tree().paused == true:
		get_tree().paused = false
		$Control_Pausa_Activada.visible = false
	## SEGUNDA CONDICIONAL
	else:
		get_tree().paused = true
		$Control_Pausa_Activada.visible = true
	pass # Replace with function body.

## METODO PARA DETECTAR LA ACCION DE TECLADO
func _input(event):
	if event.is_action_pressed("ui_accept"):
		var boton = $Control_Pausa_Activada/Control_Botones_Pausa.get_focus_owner()
		
		if boton and boton is Button:
			boton.emit_signal("pressed")
	pass # Replace with function body.

## BOTON CONTINUAR 
func _on_Button_Continuar_pressed():
	if get_tree().paused == true:
		get_tree().paused = false
		$Control_Pausa_Activada.visible = false
	pass # Replace with function body.

## BOTON HOME
func _on_Button_Home_pressed():
	get_tree().call_deferred("change_scene","res://NODOS/MAIN/MAIN.tscn")
	pass # Replace with function body.

## BOTTON VALIDAR SI DESEA SALIR
func _on_Boton_Salir_pressed():
	# CONTROLES VISIBLE Y LOS QUE NO
	$Control_Boton_Pausa.visible = false
	$Control_Pausa_Activada.visible = false
	$Control_Salir_Juego.visible = true
	# RESALTAR BOTON
	$Control_Salir_Juego/Control_Boton/Button.grab_focus()
	pass # Replace with function body.


## METODO PARA DETECTAR LA ACCION DE TECLADO
func _input2(event):
	if event.is_action_pressed("ui_accept"):
		var boton = $Control_Salir_Juego/Control_Boton.get_focus_owner()
		
		if boton and boton is Button:
			boton.emit_signal("pressed")
	pass # Replace with function body.

## METODO VACIDO
func _on_Button_pressed():
	## NO HACER NADA
	pass # Replace with function body.

## BOTON PARA VOLVER AL JUEGO
func _on_Button_Volver_pressed():
	if get_tree().paused == true:
		get_tree().paused = false
		$Control_Pausa_Activada.visible = false
		$Control_Salir_Juego.visible = false
		$Control_Boton_Pausa.visible = true
	pass # Replace with function body.

## BOTON SALIR DEL TODO DEL JUEGO
func _on_Boton_Confirmar_pressed():
	get_tree().quit()
	pass # Replace with function body.

## METODO GAME OVER
func MOSTRAR_GAME_OVER():
	# OCULTAR TODO
	$Control_Fondo_Roca.visible = true
	$Control_Vidas_Jugador.visible = false
	$Control_Nivel_Juego.visible = false
	$Control_Puntos_Juego.visible = false
	$Control_Medeallas.visible = false
	$Control_Tiempo_Juego.visible = false
	$Control_Boton_Pausa.visible = false
	# MOSTAR MENSAJE GAME OVER
	$Control_Mensaje_GameOver.visible = true
	# REPRODUCIR SONIDO
	$Control_Mensaje_GameOver/Control_Sonido_GAME_OVER/Sonido_GameOver.play()
	# MOSTRAR EL NIVEL EN EL QUE QUEDO
	$Control_Mensaje_GameOver/Control_GO_Nivel/Mostrar_Nivel_Perdio.text = str(Global.Nivel_Juego)
	# MOSTRAR PUNTOS ACTUALES
	$Control_Mensaje_GameOver/Control_Puntos_Actuales/Mostrar_Puntos_Actuales.text = str(Global.Puntos)
	# MOSTAR MEDALLAS ACTUALES
	$Control_Mensaje_GameOver/Control_Medallas_Actuales/Mostrar_Medallas_Actuales.text = str(Global.Medellas)
	# MOSTRAR EL PUNTAJE MAXIMO
	$Control_Mensaje_GameOver/Control_Puntos_Maximos/Mostrar_Puntos_Actuales.text = str(Global.Maximo_Puntos)
	# MOSTRAR BOTON
	$Control_Mensaje_GameOver/Control_Botones/Button.grab_focus()
	pass # Replace with function body.

## METODO PARA DETECTAR LA ACCION DE TECLADO
func _input3(event):
	if event.is_action_pressed("ui_accept"):
		var boton = $Control_Mensaje_GameOver/Control_Botones.get_focus_owner()
		
		if boton and boton is Button:
			boton.emit_signal("pressed")
	pass # Replace with function body.

## METODO VACIDO
func _on_Button_pressed3():
	## NO HACER NADA
	pass # Replace with function body.

# BOTON JUGAR OTRA VEZ
func _on_Button_Jugar_OtraVez_pressed():
	get_tree().call_deferred("reload_current_scene")
	emit_signal("SENAL_RESTABLECER_VARIABLES_GLOBALES")
	pass # Replace with function body.

# BOTON DE GAME OVER SALIR DEL JUEGO
func _on_Boton_Salir_GO_pressed():
	# CONTROLES VISIBLE Y LOS QUE NO
	$Control_Boton_Pausa.visible = false
	$Control_Pausa_Activada.visible = false
	$Control_Mensaje_GameOver.visible = false
	$Control_Salir_Juego.visible = true
	# RESALTAR BOTON
	$Control_Salir_Juego/Control_Boton/Button.grab_focus()
	pass # Replace with function body.



func MOSTRAR_MISION_CUMPLIDA():
	# OCULTAR TODO
	$Control_Fondo_Roca.visible = false
	$Control_Vidas_Jugador.visible = false
	$Control_Nivel_Juego.visible = false
	$Control_Puntos_Juego.visible = false
	$Control_Medeallas.visible = false
	$Control_Tiempo_Juego.visible = false
	$Control_Boton_Pausa.visible = false
	$Control_Mensaje_GameOver.visible = false
	$Control_Salir_Juego.visible = false
	$Control_Pausa_Activada.visible = false
	# MOSTRAR MISION CUMPLIDA
	$Control_Mision_Cumplida.visible = true
	# ANIMAR MISION CUMPLIDA
	$Control_Mision_Cumplida/Control_Animacion_Personaje/Animation_Personaje_Mision_Completada.play("Animation_Mision_Cumplida")
	yield($Control_Mision_Cumplida/Control_Animacion_Personaje/Animation_Personaje_Mision_Completada,"animation_finished")
	# INICIAR EL TIMER PASAR NIVEL
	pass


func _on_AnimationPlayer_animation_finished(anim_name):
	# DETENER LA ANIMACION
	$Control_Mision_Cumplida/Control_Animacion_Personaje/Animation_Personaje_Mision_Completada.stop()
	var Pasar_Nivel = Global.Nivel_Juego
	Pasar_Nivel += 1
	if Pasar_Nivel == 1:
		print("Nivel 1")
		get_tree().change_scene("res://NODOS/NIVEL_"+Pasar_Nivel+"/Nivel_"+Pasar_Nivel+".tscn")
	if Pasar_Nivel == 2:
		print("Nivel 2")
		get_tree().change_scene("res://NODOS/NIVEL_"+Pasar_Nivel+"/Nivel_"+Pasar_Nivel+".tscn")
	if Pasar_Nivel == 3:
		print("Nivel 3")
		get_tree().change_scene("res://NODOS/NIVEL_"+Pasar_Nivel+"/Nivel_"+Pasar_Nivel+".tscn")
	if Pasar_Nivel == 4:
		print("Nivel 4")
		get_tree().change_scene("res://NODOS/NIVEL_"+Pasar_Nivel+"/Nivel_"+Pasar_Nivel+".tscn")
	if Pasar_Nivel == 5:
		Global.Nivel_Juego = 0
		get_tree().change_scene("res://NODOS/MAIN/MAIN.tscn")
	#get_tree().change_scene("res://NODOS/NIVEL_"+Pasar_Nivel+"/Nivel_"+Pasar_Nivel+".tscn")
	pass # Replace with function body.
