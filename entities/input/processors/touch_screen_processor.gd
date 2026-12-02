extends InputInterface
class_name TouchScreenProcessor

## right stick actions, only the gamepad aims with them
const _LOOK_LEFT_ACTION : StringName = &"look_left_p1"
const _LOOK_RIGHT_ACTION : StringName = &"look_right_p1"
const _LOOK_UP_ACTION : StringName = &"look_up_p1"
const _LOOK_DOWN_ACTION : StringName = &"look_down_p1"

@export_range(0.1, 0.5) var aim_deadzone : float = 0.1

## when the player is not moving the right stick, we keep looking at the same point
var _last_point_position : Vector2 = Vector2.ZERO


## called when we are going to start using this input
func enter_input_type() -> void:
	pass # TODO: show the touch aim reticle


## called when we are going to stop using this input and change to another
func exit_input_type() -> void:
	pass # TODO: hide the touch aim reticle


## here we need to calculate where to look according to right stick
func get_look_at() -> Vector2:
	# we get the input of the right stick of the gamepad
	var stick_input : Vector2 = Input.get_vector(_LOOK_LEFT_ACTION, _LOOK_RIGHT_ACTION, _LOOK_UP_ACTION, _LOOK_DOWN_ACTION)
	# we cache the last input, this will help us with the shooting too
	_last_point_position = stick_input
	# we return the last input value
	return _last_point_position


## true while the shoot input is held
func is_shot_pressed() -> bool:
	return _last_point_position.length() > aim_deadzone
