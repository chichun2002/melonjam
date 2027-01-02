class_name Player
extends CharacterBody3D


const SPEED = 5.0
@export var JUMP_VELOCITY: float = 4.5
@export var acceleration: float = 25.0
@export var air_control: float = 0.5

#@export var mouse_sensitivity = 0.005
#@export var tilt_limit := deg_to_rad(75)

@onready var pivot: Node3D = %CameraPivot
@onready var spring_arm: SpringArm3D = %SpringArm3D
@onready var debug: Node3D = %Debug

#func _ready() -> void:
#	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
#	spring_arm.add_excluded_object(get_rid())
	
#func _unhandled_input(event: InputEvent) -> void:
#	if event is InputEventMouseMotion:
#		pivot.rotation.y -= event.screen_relative.x * mouse_sensitivity
#		pivot.rotation.x = clampf(
#			pivot.rotation.x - event.screen_relative.y * mouse_sensitivity, 
#			-tilt_limit, 
#			tilt_limit
#		)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var control := 1.0 if is_on_floor() else air_control
	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()#.rotated(Vector3.UP, pivot.global_rotation.y)
	var step: float = acceleration * control * delta
	if direction:
		velocity.x = move_toward(velocity.x, direction.x * SPEED, step)
		velocity.z = move_toward(velocity.z, direction.z * SPEED, step)
	else:
		velocity.x = move_toward(velocity.x, 0, step)
		velocity.z = move_toward(velocity.z, 0, step)
	
	move_and_slide()
	
	if Vector2(velocity.x, velocity.z).length() > 0.1:
		var angle := atan2(-velocity.x, -velocity.z)
		var debug_rotation := rotate_toward(debug.rotation.y, angle, step)
		debug.rotation.y = debug_rotation
	
