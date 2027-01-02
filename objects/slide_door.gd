class_name SlideDoor
extends Node3D

@export var open: bool = false

@onready var left: Node3D = %Left
@onready var right: Node3D = %Right
@onready var left_closed: float = left.position.x
@onready var right_closed: float = right.position.x

var tween: Tween = null

func switch_state() -> void:
	open = !open
	var slide := 1.0 if open else 0.0

	if tween != null:
		tween.kill()
	tween = create_tween().set_parallel().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(left, "position:x", left_closed + slide, 0.4)
	tween = create_tween().set_parallel().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(right, "position:x", right_closed - slide, 0.4)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		switch_state()

func set_open(value: bool) -> void:
	if open != value:
		switch_state()
