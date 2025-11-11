#Apple.gd
extends Node2D
@export var dttime: float = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#dttime += delta
	#if dttime > 2:
		#global_position = MapManager.get_random_position(Vector2i.ZERO, 1)
		#dttime = 0
		

func _on_mapa_map_loaded() -> void:
	global_position = MapManager.get_random_position(Vector2i.ZERO, 1)


func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	print("Area")
	global_position = MapManager.get_random_position(Vector2i.ZERO, 1)
