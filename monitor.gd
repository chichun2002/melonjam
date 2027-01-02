class_name CameraMonitor
extends Node3D

@onready var screen: MeshInstance3D = %Screen
@onready var source: SubViewport = $SubViewport

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var material := StandardMaterial3D.new()
	material.shading_mode = StandardMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_texture = source.get_texture()
	screen.material_override = material

func show_camera(camera: Camera3D) -> void:
	RenderingServer.viewport_attach_camera(source.get_viewport_rid(), camera.get_camera_rid())
