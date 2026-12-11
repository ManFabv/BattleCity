extends Node
class_name CameraShake

@export_group("Events")
## listened to know when to shake
@export var _on_camera_shaked : BaseEvent

@export_group("References")
## camera reference
@export var camera : Camera3D
## noise generator used to create smooth random values
@export var noise : FastNoiseLite

@export_group("Config")
## used to control how much noise variation is applied
@export_range(0.0, 1.0) var shake_frequency : float = 0.05:
	get:
		return shake_frequency
	set(new_value):
		shake_frequency = clampf(new_value, 0.0, 1.0)

## the trauma value, clamped between 0 and 1
## will handle how much the camera shakes, 0 means no shake, 1 means maximum shake
## applying trauma will be incrementing this value and decreasing it over time
var trauma : float = 0.0:
	get:
		return trauma
	set(new_value):
		trauma = clampf(new_value, 0.0, 1.0)


## We subscribe to the camera shake event
func _ready() -> void:
	_on_camera_shaked.subscribe(_on_camera_shaked_handler, tree_exited)


func _process(_delta: float) -> void:
	pass


func _on_camera_shaked_handler(new_trauma: float) -> void:
	trauma += new_trauma
	print("random: ", noise.get_noise_2d(randf(), randf()))
	
