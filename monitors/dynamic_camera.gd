extends Camera3D

@export var target: Node3D = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if target:
		var dir := target.global_position - global_position
		global_rotation.y = atan2(-dir.x, -dir.z)