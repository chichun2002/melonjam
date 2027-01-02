class_name CameraMonitor
extends Node3D

@onready var screen: MeshInstance3D = %Screen
@onready var model: MeshInstance3D = %Model
@onready var source: SubViewport = $SubViewport

var paused := false
var model_material := StandardMaterial3D.new()
var current_camera: Camera3D = null

func toggle_pause() -> void:
	paused = !paused
	if paused:
		source.render_target_update_mode = SubViewport.UPDATE_DISABLED
		model_material.albedo_color = Color.BLACK
	else:
		source.render_target_update_mode = SubViewport.UPDATE_WHEN_VISIBLE
		model_material.albedo_color = Color.WHITE
		
	for pausable in get_tree().get_nodes_in_group("pausable"):
		if !paused: pausable.on_resumed(self)
		elif can_see(pausable): pausable.on_paused(self)
		pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var material := StandardMaterial3D.new()
	material.shading_mode = StandardMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_texture = source.get_texture()
	screen.material_override = material
	
	model.material_override = model_material
	model_material.albedo_color = Color.WHITE
	
func show_camera(camera: Camera3D) -> void:
	current_camera = camera
	RenderingServer.viewport_attach_camera(source.get_viewport_rid(), camera.get_camera_rid())
	
func can_see(pausable: Pausable) -> bool:
	var mesh := pausable.body_mesh
	var box := mesh.get_aabb()
	var spread := tan(deg_to_rad(current_camera.fov / 2.0))
	var left := 0
	var right := 0
	var above := 0
	var bellow := 0
	var behind := 0
	
	for i in 8:
		var local := current_camera.to_local(mesh.global_transform * box.get_endpoint(i))
		var limit := -local.z * spread
		if local.x < -limit: left += 1
		if local.x > limit: right += 1
		if local.y > limit: above += 1
		if local.y < -limit: bellow += 1
		if local.z > 0: behind += 1
	return !(left == 8 || right == 8 || above == 8 || bellow == 8 || behind == 8)

func _on_area_3d_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	var click:= event as InputEventMouseButton
	if click != null && click.pressed && click.button_index == MOUSE_BUTTON_LEFT:
		toggle_pause()
