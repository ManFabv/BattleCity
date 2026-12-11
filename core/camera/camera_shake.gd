extends Node
class_name CameraShake

@export_group("Events")
## listened to know when to shake
@export var _on_camera_shaked : BaseEvent

@export_group("References")
## camera reference
@export var camera : Camera3D

## the trauma value, clamped between 0 and 1
## will handle how much the camera shakes, 0 means no shake, 1 means maximum shake
## applying trauma will be incrementing this value and decreasing it over time
var trauma : float = 0.0:
	get:
		return trauma
	set(new_value):
		trauma = clampf(new_value, 0.0, 1.0)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_on_camera_shaked.subscribe(_on_camera_shaked_handler, tree_exited)


func _process(delta: float) -> void:
	pass


func _on_camera_shaked_handler(new_trauma: float) -> void:
	trauma += new_trauma
	
