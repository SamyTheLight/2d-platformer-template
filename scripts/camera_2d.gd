extends Camera2D

# Camera follow variables
@export var follow_speed_x: float = 5.0
@export var follow_speed_y: float = 5.0
@export var vertical_offset: float = -50.0

# Camera look ahead variables
@export var look_ahead_distance: float = 100.0
@export var look_ahead_speed: float = 3.0

@onready var player: CharacterBody2D = get_parent() as CharacterBody2D

var facing: float = 1.0
var look_ahead: float = 0.0

func _ready() -> void:
	top_level = true  # la cámara deja de moverse rígidamente con el jugador
	process_callback = Camera2D.CAMERA2D_PROCESS_PHYSICS
	position_smoothing_enabled = false
	global_position = player.global_position + Vector2(0.0, vertical_offset)

func _physics_process(delta: float) -> void:
	update_look_ahead(delta)
	var target: Vector2 = player.global_position + Vector2(look_ahead, vertical_offset)
	global_position.x = lerpf(global_position.x, target.x, get_weight(follow_speed_x, delta))
	global_position.y = lerpf(global_position.y, target.y, get_weight(follow_speed_y, delta))

# Adelanta la cámara hacia el último lado al que se ha movido el jugador
func update_look_ahead(delta: float) -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	if direction != 0.0:
		facing = signf(direction)
	look_ahead = lerpf(look_ahead, facing * look_ahead_distance, get_weight(look_ahead_speed, delta))

# Suavizado independiente de los FPS
func get_weight(speed: float, delta: float) -> float:
	return 1.0 - exp(-speed * delta)
