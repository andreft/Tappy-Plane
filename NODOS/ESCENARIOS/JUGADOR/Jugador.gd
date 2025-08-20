extends RigidBody2D

##SEÑALES DE IMPACTO
signal SENAL_JUGADOR_GAME_OVER

## VARIABLE DE VELOCIDAD DEL JUGADOR
export var velocidad = 1

# 
var PUEDE_SUBIR = false

# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite.animation = Global.Estilos["Jugador"]
	
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#DETECTAR_VIDAS_GAME_OVER()
	pass # Replace with function body.

## SENAL DE DETECTAR GAME OVER QUE VIENE DE LOS GOLPES
func DETECTAR_VIDAS_GAME_OVER():
	emit_signal("SENAL_JUGADOR_GAME_OVER")
	queue_free()
	pass # Replace with function body.

## SENAL PARA ACTIVAR EL SONIDO DE GOLPE EN EL JUGADOR
func DETECTAR_SENAL_GOLPE_RECBIDO():
	$Sonido_Golpe.play()
	pass # Replace with function body.

## DETETAR TECLA DE ACCION
func _input(event):
#	if event.is_action_pressed("ui_up"):
#		METODO_MOVER_AVION()
	if PUEDE_SUBIR == true:
		if event.is_action_pressed("ui_up"):
			METODO_MOVER_AVION()
		
	pass # Replace with function body.

## METODO PARA MOVER AL JUGADOR HACIA ARRIBA ENCONTRA DE LA GRAVEDAD
func METODO_MOVER_AVION():
	$Sonido_Subir.play()
	linear_velocity = Vector2(0, -240)
	#$AnimatedSprite.look_at($Position2D_Arriba.global_position)
	pass # Replace with function body.

## DETENER AUDIO - ACTUALMENTE DESACTIVADO
func _on_Sonido_Sube_finished():
	queue_free()
	pass # Replace with function body.

#NUEVO CODIGO PARA HAPPY BIRD 
#func _integrate_forces(state: Physics2DDirectBodyState):
#	if state.linear_velocity.y > velocidad * 0.5:
#		$AnimatedSprite.rotation = lerp_angle($AnimatedSprite.rotation,$Position2D_Abajo.position.normalized().angle(),0.1)
#		pass
#	if Input.is_action_just_pressed("ui_up"):
#		METODO_VOLAR_FLAPY_BIRD(state)
#	pass # Replace with function body.

#func METODO_VOLAR_FLAPY_BIRD(state: Physics2DDirectBodyState):
#	state.linear_velocity = Vector2.UP * velocidad
#	$AnimatedSprite.look_at($Position2D_Arriba.global_position)
#	pass # Replace with function body.
