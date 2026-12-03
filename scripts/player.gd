extends CharacterBody2D

# Player movement variables
@export var move_speed: float = 200.0
@export var sprint_multiplier: float = 1.8
@export var acceleration: float = 10.0

# Player jump variables
@export var jump_height: float = 100.0
@export var jump_time_to_peak: float = 0.5
@export var jump_time_to_descent: float = 0.4
@export var jump_gravity_multiplier: float = 1.0
@export var coyote_time: float = 0.1  # segundos de margen tras salir del borde

# Player state variables
@onready var jump_velocity: float = ((2.0 * jump_height) / jump_time_to_peak) * -1.0
@onready var jump_gravity: float = ((-2.0 * jump_height) / (jump_time_to_peak * jump_time_to_peak)) * -1.0
@onready var fall_gravity: float = ((-2.0 * jump_height) / (jump_time_to_descent * jump_time_to_descent)) * -1.0

var is_sprinting: bool = false
var coyote_timer: float = 0.0

func _physics_process(delta: float) -> void:
	update_coyote_timer(delta)
	velocity.y += get_jump_gravity() * delta
	velocity.x = lerp(velocity.x, get_input_velocity() * get_current_speed(), acceleration * delta)

	if Input.is_action_just_pressed("jump") and can_jump():
		jump()
	
	move_and_slide()

func get_jump_gravity() -> float:
	if velocity.y < 0.0:
		return jump_gravity * jump_gravity_multiplier
	else:
		return fall_gravity * jump_gravity_multiplier

func get_input_velocity() -> float:
	return Input.get_axis("move_left", "move_right")

func get_current_speed() -> float:
	if is_on_floor():
		is_sprinting = Input.is_action_pressed("sprint")
	return move_speed * sprint_multiplier if is_sprinting else move_speed

func update_coyote_timer(delta: float) -> void:
	if is_on_floor():
		coyote_timer = coyote_time
	else:
		coyote_timer = maxf(coyote_timer - delta, 0.0)

func can_jump() -> bool:
	return is_on_floor() or coyote_timer > 0.0

func jump() -> void:
	velocity.y = jump_velocity
	coyote_timer = 0.0  # evita un segundo salto en el aire
