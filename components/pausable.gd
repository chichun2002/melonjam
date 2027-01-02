class_name Pausable
extends Node3D

signal changed

@export var body_mesh: MeshInstance3D

var can_save := true
var copies := {}
var template: Node3D = null

func _ready() -> void:
	add_to_group("pausable")
	if get_child_count() > 0:
		template = get_child(0)
		remove_child(template)
	
func is_held() -> bool:
	return !copies.is_empty()
	
func on_paused(monitor: CameraMonitor) -> void:
	if !can_save:
		return
	var copy: Node3D = null
	if template != null:
		copy = template.duplicate()
		get_tree().current_scene.add_child(copy)
		copy.global_transform = global_transform * template.transform
	copies[monitor] = copy
	changed.emit()
	
func on_resumed(monitor: CameraMonitor) -> void:
	if !copies.has(monitor):
		return
	if copies[monitor] != null:
		copies[monitor].queue_free()
	copies.erase(monitor)
	changed.emit()