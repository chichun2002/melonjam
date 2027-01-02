extends Node3D

@export var plate1: Plate
@export var plate2: Plate
@export var plate3: Plate

@export var door: SlideDoor

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if plate1.is_pressed() and plate2.is_pressed() and plate3.is_pressed():
		door.set_open(true)
	elif door.open:
		door.set_open(false)
