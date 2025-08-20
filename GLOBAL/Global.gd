extends Node

## VARIABLES GLOBALES DEL JUEGO
# ESTILO Y EL COLOR DEL JUGADOR
var Estilos = {"Jugador":"Rojo"}
# VIDA DEL JUGADOR
var Vida_Jugador = 3
# NIVEL 
var Nivel_Juego = 0
# PUNTOS DEL NIVEL
var Puntos = 0
# MEDALLAS DEL NIVEL
var Medellas = 0
# RELOJ DEL JUEGO
var Reloj = 301


##







var Total_Puntos = Puntos
var Juego_En_Curso = true
var Maximo_Puntos = Total_Puntos

var DATOS_JUEGOS = {
	'Maximo_Puntos': Maximo_Puntos
}

func _ready():
	CARGAR_JUEGO()

func CAMBIAR_PUNTOS(Puntos):
	Maximo_Puntos = Puntos
	DATOS_JUEGOS['Maximo_Puntos'] = Maximo_Puntos
	GUARDAR_JUEGO()
	

func GUARDAR_JUEGO():
	var file = File.new()
	file.open('res://data.save', File.WRITE)
	file.store_line(to_json(DATOS_JUEGOS))
	file.close()
	
func CARGAR_JUEGO():
	var file = File.new()
	if file.file_exists('res://data.save'):
		file.open('res://data.save',File.READ)
	else:
		return
	while file.get_position() < file.get_len():
		var DATAJSON = parse_json(file.get_line())
		Maximo_Puntos = DATAJSON['Maximo_Puntos']
	file.close()
