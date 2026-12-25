extends CharacterBody2D
@export var max_speed: float = 220.0
@export var ground_accel: float = 1800.0
@export var ground_friction: float = 1600.0
@export var air_accel: float = 1200.0
@export var air_friction: float = 400.0

@export var jump_velocity: float = -380.0
@export var jump_cut_multiplier: float = 0.5
@export var fall_gravity_multiplier: float = 1.4
@export var max_fall_speed: float = 600.0
@export var coyote_time: float = 0.1
@export var jump_buffer_time: float = 0.1

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
var coyote_timer: float = 0.0
var jump_buffer_timer: float = 0.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	handle_timers(delta)
	apply_gravity(delta)
	handle_jump()
func handle_timers(delta: float) -> void:
	if is_on_floor(): coyote_timer = coyote_time
	else: coyote_timer = max(0.0, coyote_timer - delta)
	
	if Input.is_action_just_pressed("Jump"):
		jump_buffer_time = jump_buffer_time
	else: jump_buffer_time = max(0.0, jump_buffer_timer - delta)

func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		var current_gravity = gravity*fall_gravity_multiplier if velocity.y>0 else gravity
		velocity.y = min(velocity.y + current_gravity*delta, max_fall_speed)

func handle_jump() -> void:
	if jump_buffer_timer > 0.0 and coyote_timer > 0.0:
		velocity.y = jump_velocity
		coyote_timer = 0.0
		jump_buffer_timer = 0.0	
	
	if Input.is_action_just_released("Jump") and velocity.y < 0.0: velocity.y *= jump_cut_multiplier
