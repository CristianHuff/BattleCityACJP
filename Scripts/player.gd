extends Area2D

@export var speed: float =25.0
@onready var sprite_2d: Sprite2D = $Sprite2D

@onready var front_raycasts: Array[RayCast2D] = [
	$RayCasts/Front/CenterRayCast,
	$RayCasts/Front/LeftCast,
	$RayCasts/Front/RightRayCast
]
var velocity = Vector2.ZERO

func _ready() -> void:
	print_debug(front_raycasts)
	
func _physics_process(delta: float) -> void:
	var input_vector = get_input()
	
	if input_vector == Vector2.ZERO:
		return

	update_tank_rotation(input_vector)
	
	velocity = input_vector * speed * delta
	
	position +=velocity

func get_input() -> Vector2:
		if Input.is_action_pressed("right"):
			return Vector2.RIGHT
		if Input.is_action_pressed("left"):
			return Vector2.LEFT
		if Input.is_action_pressed("down"):
			return Vector2.DOWN
		if Input.is_action_pressed("up"):
			return Vector2.UP
			
		return Vector2.ZERO
		
func update_tank_rotation(input_vector:Vector2) -> void:
		if input_vector == Vector2.RIGHT:
			rotation = PI/2
		elif input_vector == Vector2.DOWN:
			rotation = PI
		elif input_vector == Vector2.LEFT:
			rotation = -PI/2
		elif input_vector == Vector2.UP:
			rotation = 0
