extends Area2D

export (int) var velocidad = -200

# Called when the node enters the scene tree for the first time.
func _ready():
	$Sonido_Efecto_Viento.play()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.

func _process(delta):
	move_local_x(velocidad*delta)
	if global_position.x <= -2500:
		# ELIMINAR LA MONTANA
		queue_free()
	pass # Replace with function body.

func _on_Montana_Hierva_AB_body_entered(body):
	if body.is_in_group("JUGADOR"):
		body.DETECTAR_SENAL_GOLPE_RECBIDO()
		Global.Vida_Jugador -= 1
		# OTRA CONDICIONAL
		if Global.Vida_Jugador == 0:
			body.DETECTAR_VIDAS_GAME_OVER()
		# ELIMINAR EL NODO
		#queue_free()
	pass # Replace with function body.

