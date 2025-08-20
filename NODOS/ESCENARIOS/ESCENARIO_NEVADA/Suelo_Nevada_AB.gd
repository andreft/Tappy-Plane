extends Area2D

## VARIABLES DEL JUEGO
export (int) var  Velocidad = -220

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	move_local_x(Velocidad * delta)
	
	if global_position.x <= -1920:
		global_position.x = 5748
	pass # Replace with function body.

# CONTACTO CON EL BODY
func _on_Suelo_Nevada_AB_body_entered(body):
	if body.is_in_group("JUGADOR"):
		$Sonido_Golpe.play()
		Global.Vida_Jugador -= 1
		#
		if Global.Vida_Jugador == 0:
			body.DETECTAR_VIDAS_GAME_OVER()
	pass # Replace with function body.
