extends Node2D

## NIVEL DEL JUEGO
var Nivel_Juego_Local = 1

### TRAER EL NODO DE ESCENARIOS
export (PackedScene) var Montana_Roca
export (PackedScene) var Medallas

# Called when the node enters the scene tree for the first time.
func _ready():
	$Control_Sonido_Juego/Sonido_Juego.play()
	Global.Nivel_Juego = Nivel_Juego_Local
	$HUB/Control_Nivel_Juego/Label_Nivel_Juego.text = str(Global.Nivel_Juego)
	### RETIRAR LA ACCION DE PAUSA EN EL PROCESO DEL NODO
	if get_tree().paused == true:
		get_tree().paused = false
	##############################
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	METODO_ANIMAR_FONDO_BACKGROUND()
	#METODO_GENERAR_MONTANAS_ROCA_CONTINUAMENTE()
	pass # Replace with function body.

### METODO PARA ANIMAR EL FONDO DE PANTALLA DEL NIVEL
func METODO_ANIMAR_FONDO_BACKGROUND():
	$Control_Background/Background_1.scroll_base_offset.x -= 0.9
	#$Control_Background/Background_2.scroll_base_offset.x -= 0.6 
	#$Control_Background/Background_3.scroll_base_offset.x -= 0.5 
	#$Control_Background/Background_4.scroll_base_offset.x -= 0.1 
	#$Control_Background/Background_5.scroll_base_offset.x -= 0.1
	#$Control_Background/Background_6.scroll_base_offset.x -= 0.0 
	#$Control_Background/Background_7.scroll_base_offset.x -= 0.2
	pass # Replace with function body.

## TIMER PARA INCIIAR EL POPUP DEL NIVEL
func _on_Timer_Pop_Iniciar_Nivel_timeout():
	$Control_PopUp_Nivel.visible = true
	$Control_PopUp_Nivel/AnimationPlayer_Pop_Nivel.play("Animacion_Pop_Up_Nivel_1")
	pass # Replace with function body.

## ANIMACION TERMINA Y HACE LO SIGUIENTE
func _on_AnimationPlayer_Pop_Nivel_animation_finished(anim_name):
	$Control_PopUp_Nivel.visible = false
	$Control_PopUp_Nivel/AnimationPlayer_Pop_Nivel.stop()
	# INICIAR EL RELOJ DEL READY
	$Control_PopUp_Saludo/Timer_Listos_Ready.start()
	pass # Replace with function body.

## TIMER DE INICIAR LISTOS FUERA YA
func _on_Timer_Listos_Ready_timeout():
	$Control_PopUp_Saludo.visible = true
	$Control_PopUp_Saludo/AnimationPlayer_Pop_Ready.play("Animacion_Pop_Up_Ready")
	pass # Replace with function body.

## ANIMACION TERMINA Y HACE
func _on_AnimationPlayer_Pop_Ready_animation_finished(anim_name):
	$Control_PopUp_Saludo/AnimationPlayer_Pop_Ready.stop()
	$Control_PopUp_Saludo.visible = false
	$Control_Tiempo_Iniciar_Jugador/Timer_Hacer_Visibble_Jugador.start()
	pass # Replace with function body.

## TIMER INICIAR JUEGO
func _on_Timer_Hacer_Visibble_Jugador_timeout():
	# OBJETOS VISIBLES E INICIAR LOS RELOJS
	$Control_Tiempo_Iniciar_Jugador.visible = true
	$Jugador.visible = true
	$Jugador.PUEDE_SUBIR = true
	$Control_Tiempo_Iniciar_Jugador/Timer_Quitar_Anuncio.start()
	$Control_Mecanias_Juego/Timer_Juego.start()
	pass # Replace with function body.

## TIMER QUITAR ANUNCIO DEL MOVER JUGADOR Y BASE
func _on_Timer_Quitar_Anuncio_timeout():
	$Control_Tiempo_Iniciar_Jugador.visible = false
	$Control_Tiempo_Iniciar_Jugador/StaticBody2D_Base_Jugador/CollisionShape2D.set_deferred("disabled", true)
	pass # Replace with function body.

### TIEMPO DE ACCION DEL JUEGO - CONTROLADOR DE LO QUE OCURRE Y COMO OCURRE
func _on_Timer_Juego_timeout():
	Global.Reloj -= 1 ### INCREMENTAR EN 1 SEGUNDO EL RELOJ, 1 ES ENTERO	
	$HUB.ACTUALIZAR_RELOJ_JUEGO(Global.Reloj) ### VISUALIZAR EL INCREMENTO EN PANTALLA
	$HUB.ACTUALIZAR_PUNTOS_JUEGO(Global.Puntos)
	$HUB.ACTUALIZAR_MEDALLAS_JUEGO(Global.Medellas)
	### CONDICIONALES DEL JUEGO 
	if Global.Reloj == 298:
		$Control_Timer_Montana_Roca/Timer_Llamar_Montana.start()
		#
	## SEGUNDA CONDICIONAL
	if Global.Reloj == 0:
		$Control_Sonido_Juego/Sonido_Juego.stop()
		Global.Vida_Jugador = 0
		$Jugador.DETECTAR_VIDAS_GAME_OVER()
		#
	## TERCERA CONDICIONAL	
	if Global.Puntos >= 20:
		MISION_CUMPLIDA_GANO_NIVEL()
		#
	pass # Replace with function body.

## TIMER LLAMAR OBSTACULOS MONTANA ROCA
func _on_Timer_Llamar_Montana_timeout():
	METODO_CREAR_MONTANA_ROCA()
	pass # Replace with function body.

## METODO PARA GENERAR EN PANTALLA LA MONTANA ROCA
func METODO_CREAR_MONTANA_ROCA():
	# GENERAR NODO DE MONTANA
	var Obj_Montana_Roca = Montana_Roca.instance()
	Obj_Montana_Roca.global_position = Vector2(3756.708, rand_range(-200,260))
	add_child(Obj_Montana_Roca)
	# GENERAR NODO DE MEDALLAS
	var Obj_Medallas = Medallas.instance()
	Obj_Medallas.global_position = Vector2(Obj_Montana_Roca.global_position.x,Obj_Montana_Roca.global_position.y+1150)
	add_child(Obj_Medallas)
	pass # Replace with function body.
	
# SENAL DEL JUGADOR PARA GAME OVER
func _on_Jugador_SENAL_JUGADOR_GAME_OVER():
	# AUDIOS
	$Control_Sonido_Juego/Sonido_Juego.stop()
	$Control_Sonido_Jugador_Dead/Sonido_Dead.play()
	# OCULTAR TODO
	$HUB.MOSTRAR_GAME_OVER()
	# DETENER LA GENERACION DE MONTANA
	$Control_Timer_Montana_Roca/Timer_Llamar_Montana.stop()
	# ELIMINAR LAS MONTANAS
	get_tree().call_group("MONTANA", "queue_free")
	# ELIMINAR LOS PUNTOS EN PANTALLA
	get_tree().call_group("PUNTOS", "queue_free")
	pass # Replace with function body.

# SENAL PARA RESTABLECER VARIABLES GLOBALES
func _on_HUB_SENAL_RESTABLECER_VARIABLES_GLOBALES():
	# VIDA DEL JUGADOR
	Global.Vida_Jugador = 3
	# NIVEL 
	Global.Nivel_Juego = 1
	# PUNTOS DEL NIVEL
	Global.Puntos = 0
	# MEDALLAS DEL NIVEL
	Global.Medellas = 0
	# RELOJ DEL JUEGO
	Global.Reloj = 301
	pass # Replace with function body.

## METODO MISION CUMPLIDA 
func MISION_CUMPLIDA_GANO_NIVEL():
	## OCULTAR JUGADOR
	$Jugador.visible = false
	$Jugador/CollisionShape2D.set_deferred("disabled", true)
	$Jugador.PUEDE_SUBIR = false
	## OCULTAR SUELO ROCA
	$Control_Suelo_Roca.visible = false
	# DETENER LA GENERACION DE MONTANA
	$Control_Timer_Montana_Roca/Timer_Llamar_Montana.stop()
	# ELIMINAR LAS MONTANAS
	get_tree().call_group("MONTANA", "queue_free")
	# ELIMINAR LOS PUNTOS EN PANTALLA
	get_tree().call_group("PUNTOS", "queue_free")
	## OCULTAR CONTROLS EN EL HUB
	$HUB.MOSTRAR_MISION_CUMPLIDA()
	pass # Replace with function body.



