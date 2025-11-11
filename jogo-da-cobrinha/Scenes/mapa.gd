#mapa.gd

extends Node2D
@onready var tile_map_layer = $"TileMapLayer"
@onready var label = $Label
var macas_coletadas = 0
signal map_loaded
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MapManager._initialize(tile_map_layer)
	map_loaded.emit()
	print(label)
	label.text = "Maças coletadas: 0"

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	macas_coletadas += 1
	label.text = "Maças coletadas: %d" % macas_coletadas
