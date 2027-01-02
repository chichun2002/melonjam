@tool
extends Node3D

@export var default_color: Color = Color(0.95, 0.75, 0.1):
	set(value):
		default_color = value
		if light_mat:
			set_color(value)
@export var emission: float = 1.0:
	set(value):
		emission = value
		if light_mat:
			set_emission(value)
@export var trigger: Plate
@export var flicker: bool = true

var light_mat: StandardMaterial3D = null

var noise := FastNoiseLite.new()
var time := 0.0
var is_on := true

@onready var model: Node3D = %door_light_final
@onready var glow: OmniLight3D = $OmniLight3D

func _ready() -> void:
	noise.seed = 1
	noise.frequency = 1.0
	noise.fractal_type = FastNoiseLite.FRACTAL_NONE

	var lens = model.find_child("lens", true, false)
	light_mat = lens.get_active_material(0).duplicate()
	lens.set_surface_override_material(0, light_mat)
	light_mat.emission_enabled = true
	light_mat.emission_texture = light_mat.albedo_texture
	light_mat.emission_operator = BaseMaterial3D.EMISSION_OP_MULTIPLY
	set_emission(emission)
	set_color(default_color)

	for mesh: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
		mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

	if trigger != null && !Engine.is_editor_hint():
		trigger.pressed_changed.connect(on_plate_changed)


func set_color(color: Color) -> void:
	light_mat.albedo_color = color
	light_mat.emission = color
	glow.light_color = color


func set_emission(value: float) -> void:
	light_mat.emission_energy_multiplier = value * 10.0
	glow.light_energy = value

func on_plate_changed(pressed: bool) -> void:
	is_on = !pressed
	set_emission(emission if is_on else 0.0)

func _process(delta: float) -> void:
	time += delta
	if !flicker || !is_on || Engine.is_editor_hint():
		return
	var brightness := 1.0
	if noise.get_noise_1d(time * 0.8) > 0.5:
		brightness -= 0.5 * absf(noise.get_noise_1d(time * 15.0 + 1000.0))
	set_emission(emission * brightness)

	if time > 1000000.0:
		time = 0.0
