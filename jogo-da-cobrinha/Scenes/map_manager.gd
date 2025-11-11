extends Node
@export var tilemap_layer: Node
@export var used_rect: Rect2i

func _initialize(tile_map_layer):
	tilemap_layer = tile_map_layer
	used_rect = tilemap_layer.get_used_rect()
	print(get_random_position())

func get_random_position(blocked_tile: Vector2i = Vector2i(0, 0), limitator: int = 0):
	var vec = blocked_tile
	
	var min_x = used_rect.position.x + limitator
	var max_x = used_rect.position.x + used_rect.size.x - 1 - limitator
	var min_y = used_rect.position.y + limitator
	var max_y = used_rect.position.y + used_rect.size.y - 1 - limitator

	while vec == blocked_tile:
		var x = randi_range(min_x, max_x)
		var y = randi_range(min_y, max_y)
		vec = Vector2i(x, y)

	return tilemap_layer.map_to_local(vec)

func _process(delta: float) -> void:
	pass
