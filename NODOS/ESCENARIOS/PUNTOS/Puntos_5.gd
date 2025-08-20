extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimationPlayer.play("Animation_Puntos_5")
	$Sonido_Puntos.play()
	pass # Replace with function body.

## TIMER ELIMINAR EL PUNTO DE PANTALLA
func _on_Timer_Eliminar_Punto_timeout():
	queue_free()
	pass # Replace with function body.

## CUANDO EL SONIDO TERMINA ELIMINA AL PUNTO
func _on_Sonido_Puntos_finished():
	queue_free()
	pass # Replace with function body.
