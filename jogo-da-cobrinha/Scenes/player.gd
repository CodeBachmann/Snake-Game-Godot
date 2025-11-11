extends Node2D

@onready var body = $CharacterBody2D
@onready var sprite = $CharacterBody2D/Sprite2D
var body_segments: Array[Node2D] = [] # Array para armazenar os nós do corpo
var tail_history: Array[Vector2] = [] # Array para armazenar posições passadas
var direction_history: Array[Vector2] = []
var direction = Vector2(0,0)
var dttime: float = 0
var is_moving: bool = false
var target_position: Vector2
const TILE_SIZE = 16
var next_direction = 1
var segments_to_add: int = 0
var limb: int
var angle: float
enum Limbs {LINE, CURVE, TAIL}
@export var segment_scene: PackedScene

func _process(delta: float) -> void:
	dttime += delta
	if dttime > 2:
		print("Player:", body.position)
		dttime = 0

func _physics_process(delta):
	
	if Input.is_action_pressed("ui_right") and direction != Vector2(-1,0):
		next_direction = Utils.Directions.RIGHT
		
	if Input.is_action_pressed("ui_left") and direction != Vector2(1,0):
		next_direction = Utils.Directions.LEFT
		
	if Input.is_action_pressed("ui_down") and direction != Vector2(0,-1):
		next_direction = Utils.Directions.DOWN
		
	if Input.is_action_pressed("ui_up") and direction != Vector2(0,1):
		next_direction = Utils.Directions.UP
	
	if is_moving:
		body.global_position = body.global_position.lerp(target_position, delta * 40)
		if target_position.is_equal_approx(body.global_position):
			is_moving = false
	
	if not is_moving:
		tail_history.append(body.global_position)
		direction = Utils.get_direction_from_enum(next_direction)
		direction_history.append(direction)
		_check_and_add_segment()
		_update_segments_position()
		_manage_size()
		is_moving = true
		
		sprite.rotation = direction.angle()
		target_position = body.global_position + direction * TILE_SIZE

func _check_and_add_segment():
	if segments_to_add > 0:
		var new_segment = segment_scene.instantiate() as Node2D
		if body_segments.is_empty():
			new_segment.global_position = tail_history[0] 
		else:
			new_segment.global_position = body_segments[-1].global_position
		get_parent().add_child(new_segment)
		body_segments.append(new_segment)
		segments_to_add -= 1

func _manage_size():
	var required_history_size = body_segments.size() + 1
	
	if direction_history.size() > required_history_size:
		direction_history.pop_front()
		
	if tail_history.size() > required_history_size:
		tail_history.pop_front()

func _update_segments_position():
	var body_size = body_segments.size()
	for i in range(body_size):
		var segment = body_segments[i]
		var history_index = tail_history.size() - (i + 1)

		if history_index >= 0:
			var dir_b: Vector2 = direction_history[history_index]
			angle = dir_b.angle()
			segment.global_position = tail_history[direction_history.size() - (i + 1)] 
			segment.update_visuals(false, dir_b.angle())
			
			var history_index_next = history_index - 1
			if history_index_next >= 0:
				var dir_a: Vector2 = direction_history[history_index_next]
				print(dir_a, dir_b)
				if dir_a != dir_b:
					limb = Limbs.CURVE
					angle = calculate_tail_angle(dir_a, dir_b)
				elif i == body_size - 1:
					limb = Limbs.TAIL
				else:
					limb = Limbs.LINE
					
			segment.update_visuals(limb, angle)

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	segments_to_add += 1
	
func calculate_tail_angle(dir_a: Vector2, dir_b: Vector2) -> float:
	var a = Utils.get_enum_from_direction(dir_a)
	var b = Utils.get_enum_from_direction(dir_b)

	if a == Utils.Directions.UP and b == Utils.Directions.RIGHT:
		# |‾
		return deg_to_rad(270)
		
	if a == Utils.Directions.DOWN and b == Utils.Directions.RIGHT:
		# |_
		return deg_to_rad(180)
		
	if a == Utils.Directions.RIGHT and b == Utils.Directions.UP:
		# _|
		return deg_to_rad(90)
		
	if a == Utils.Directions.UP and b == Utils.Directions.LEFT:
		# ‾|
		return 0
		
	if a == Utils.Directions.DOWN and b == Utils.Directions.LEFT:
		# |_
		return deg_to_rad(90)
		
	if a == Utils.Directions.RIGHT and b == Utils.Directions.DOWN:
		# ‾|
		return 0.0
		
	if a == Utils.Directions.LEFT and b == Utils.Directions.UP:
		# |_
		return deg_to_rad(180)
		
	if a == Utils.Directions.LEFT and b == Utils.Directions.DOWN:
		# |‾
		return deg_to_rad(270)
		
	return 0.0
