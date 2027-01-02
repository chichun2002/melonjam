extends Node3D

@export var monitors: Array[CameraMonitor]
@export var cameras: Array[Camera3D]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in monitors.size():
		if i < cameras.size() && cameras[i] != null:
			monitors[i].show_camera(cameras[i])
	pass
