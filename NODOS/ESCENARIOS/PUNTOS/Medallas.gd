extends Area2D

## TRAER LOS PUNTOS EN PANTALLA ANIMADOS
var Puntos_1 = load("res://NODOS/ESCENARIOS/PUNTOS/Puntos_1.tscn")
var Puntos_3 = load("res://NODOS/ESCENARIOS/PUNTOS/Puntos_3.tscn")
var Puntos_5 = load("res://NODOS/ESCENARIOS/PUNTOS/Puntos_5.tscn")

# VARIABLE LOCALES
var puntos_local = 0
var medalla_local = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite.frame = int(rand_range(-1,7))
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	move_local_x(-200*delta)
	pass # Replace with function body.

## SI EL BODY ENTRA EN EL AREA SE EJECUTA
func _on_Medallas_body_entered(body):
	if body.is_in_group("JUGADOR"):
		METODO_GENERAR_PUNTOS_ALEATORIOS_ACTIVADO()
	pass # Replace with function body.

## METODO PARA GENERAR PUNTOS
func METODO_GENERAR_PUNTOS_ALEATORIOS_ACTIVADO():
	# CONDICIONAL SIN IMAGEN
	if $AnimatedSprite.frame == 0:
		# ELIMINAR NODO
		queue_free()
		
	# CONDICIONAL DE MEDALLA DE BRONCE
	if $AnimatedSprite.frame == 1:
		# DAR PUNTOS AL JUGADOR
		Global.Puntos += 1
		Global.Medellas += 1
		# ELIMINAR LA MEDALLA
		queue_free()
		# GENERAR EL PUNTO EN PANTALLA
		METODO_GENERAR_PUNTO_1_EN_PANTALLA()
		
	# CONDICIONAL SIN IMAGEN
	if $AnimatedSprite.frame == 2:
		# ELIMINAR NODO
		queue_free()
		
	# CONDICIONAL DE MEDALLA DE PLATA
	if $AnimatedSprite.frame == 3:
		# DAR PUNTOS AL JUGADOR
		Global.Puntos += 3
		Global.Medellas += 1
		# ELIMINAR LA MEDALLA
		queue_free()
		# GENERAR EL PUNTO EN PANTALLA
		METODO_GENERAR_PUNTO_3_EN_PANTALLA()
		
	# CONDICIONAL SIN IMAGEN
	if $AnimatedSprite.frame == 4:
		# ELIMINAR NODO
		queue_free()
		
	# CONDICIONAL DE MEDALLA DE ORO
	if $AnimatedSprite.frame == 5:
		# DAR PUNTOS AL JUGADOR
		Global.Puntos += 5
		Global.Medellas += 1
		# ELIMINAR LA MEDALLA
		queue_free()
		# GENERAR EL PUNTO EN PANTALLA
		METODO_GENERAR_PUNTO_5_EN_PANTALLA()
		
	# CONDICIONAL SIN IMAGEN
	if $AnimatedSprite.frame == 6:
		# ELIMINAR NODO
		queue_free()
		
	pass # Replace with function body.

## METODO GENERAR PUNTOS
func METODO_GENERAR_PUNTO_1_EN_PANTALLA():
	var Obj_Puntos_1 = Puntos_1.instance()
	Obj_Puntos_1.global_position = $Position2D_Mostrar_Puntos.global_position
	get_parent().call_deferred("add_child",Obj_Puntos_1)
	pass # Replace with function body.

## METODO GENERAR PUNTOS
func METODO_GENERAR_PUNTO_3_EN_PANTALLA():
	var Obj_Puntos_3 = Puntos_3.instance()
	Obj_Puntos_3.global_position = $Position2D_Mostrar_Puntos.global_position
	get_parent().call_deferred("add_child",Obj_Puntos_3)
	pass # Replace with function body.

## METODO GENERAR PUNTOS
func METODO_GENERAR_PUNTO_5_EN_PANTALLA():
	var Obj_Puntos_5 = Puntos_5.instance()
	Obj_Puntos_5.global_position = $Position2D_Mostrar_Puntos.global_position
	get_parent().call_deferred("add_child",Obj_Puntos_5)
	pass # Replace with function body.

## TIMER PARA ELIMINAR LA MEDALLA SI NO HA PASADO NADA
func _on_Timer_Eliminar_Medalla_timeout():
	queue_free()
	pass # Replace with function body.

## VISIBILITY SI EL NODO SALE SE ELIMINA
func _on_VisibilityNotifier2D_screen_exited():
	queue_free()
	pass # Replace with function body.
