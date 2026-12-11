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
## How fast the trauma decreases over time
@export_range(0.0, 10.0) var decay : float = 1.0
## Maximum horizontal/vertical displacement
@export var max_offset : Vector2 = Vector2(0.8, 0.8)
## Maximum rotation allowed around the camera's axis
@export_range(0.0, 1.0) var max_roll : float = 0.03
## Exponent for trauma
@export_range(1, 3) var trauma_power : int = 2
## Speed at which we move through the noise texture
@export_range(0.0, 1000.0) var noise_speed : float = 350.0

## the trauma value, clamped between 0 and 1
## will handle how much the camera shakes, 0 means no shake, 1 means maximum shake
## applying trauma will be incrementing this value and decreasing it over time
var trauma : float = 0.0:
	set(new_value):
		trauma = clampf(new_value, 0.0, 1.0)

## Where we are sampling in the noise texture, used to move smoothly along the noise map over time
var _noise_y : float = 0.0
## Stores initial rotation so we always return to the exact original angle
var _initial_roll : float = 0.0


## We subscribe to the camera shake event
## and we store the initial roll of the camera so we can reset it
func _ready() -> void:
	_initial_roll = camera.rotation.z
	_reset_camera()
	_on_camera_shaked.subscribe(_on_camera_shaked_handler, tree_exited)


func _physics_process(delta: float) -> void:
	# if we have trauma, we want to reduce it over time and apply the shake to the camera
	if trauma > 0.0:
		trauma = maxf(trauma - decay * delta, 0.0)
		_shake(delta)
	else: # when we don't have trauma, we reset the camera values
		_reset_camera()

## we increment the trauma value by the new trauma value
func _on_camera_shaked_handler(new_trauma: float) -> void:
	trauma += new_trauma
	

func _shake(delta: float) -> void:
	var amount := pow(trauma, trauma_power)
	# Advance our sampling position in the noise map
	_noise_y += noise_speed * delta
	# Sample 3 different rows of the noise map (0, 100, 200) so X, Y, and Roll 
	# move independently instead of in a predictable diagonal line
	var noise_x := noise.get_noise_2d(0.0, _noise_y)
	var noise_y := noise.get_noise_2d(100.0, _noise_y)
	var noise_roll := noise.get_noise_2d(200.0, _noise_y)
	# h_offset and v_offset shift the camera's local lens plane without breaking
	# any follow-target logic modifying camera.global_position
	camera.h_offset = max_offset.x * amount * noise_x
	camera.v_offset = max_offset.y * amount * noise_y
		# Optional slight tilt around the camera's forward axis
	camera.rotation.z = _initial_roll + (max_roll * amount * noise_roll)

## Reset the camera to its original position and rotation
func _reset_camera() -> void:
	camera.h_offset = 0.0
	camera.v_offset = 0.0
	camera.rotation.z = _initial_roll
