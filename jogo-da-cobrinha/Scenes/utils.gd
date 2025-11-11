extends Node
enum Directions { LEFT, RIGHT, UP, DOWN }
const pi = 3.14159

	


func get_direction_from_enum(next_direction: int) -> Vector2:
	var direction = 0
	if next_direction == Directions.LEFT:
		direction = Vector2(-1,0)
			
	elif next_direction == Directions.RIGHT:
		direction = Vector2(1,0)
		
	elif next_direction == Directions.UP:
		direction = Vector2(0,-1)
		
	elif next_direction == Directions.DOWN:
		direction = Vector2(0,1)
	
	return direction

func get_enum_from_direction(next_direction: Vector2) -> int:
	var direction = 0
	if next_direction == Vector2(-1,0):
		direction = Directions.LEFT
			
	elif next_direction == Vector2(1,0):
		direction = Directions.RIGHT
		
	elif next_direction == Vector2(0,-1):
		direction = Directions.UP
		
	elif next_direction == Vector2(0,1):
		direction = Directions.DOWN
	
	return direction
