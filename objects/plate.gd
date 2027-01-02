class_name Plate
extends Node3D

signal pressed_changed(pressed: bool)

@onready var mesh: MeshInstance3D = %MeshInstance3D
@onready var pausable: Pausable = %Pausable

var material: StandardMaterial3D = StandardMaterial3D.new()
var bodies_on := 0
var was_pressed := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mesh.material_override = material
	pausable.changed.connect(update_state)
	update_state()
	
func is_pressed() -> bool:
	return (bodies_on > 0 || pausable.is_held())

func update_state() -> void:
	pausable.can_save = bodies_on > 0
	var now := is_pressed()
	if now:
		material.albedo_color = Color.RED
	else:
		material.albedo_color = Color.GREEN
	if now != was_pressed:
		was_pressed = now
		emit_signal("pressed_changed", now)
	

func _on_area_3d_body_entered(body: Node3D) -> void:
	bodies_on += 1
	update_state()

func _on_area_3d_body_exited(body: Node3D) -> void:
	bodies_on -= 1
	update_state()
