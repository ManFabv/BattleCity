class_name InputManager
extends Node

## the kind of controller the player used last; NOT_SET until the first one is chosen
enum InputType { KEYBOARD_MOUSE, GAMEPAD, TOUCHSCREEN, NOT_SET }

const _TOUCHSCREEN_FEATURE : StringName = &"touchscreen"
const _KEYBOARD_MOUSE_FEATURE : StringName = &"keyboard_mouse"
const _CONSOLE_FEATURE : StringName = &"console"
const _MOBILE_FEATURE : StringName = &"mobile"

@export_group("Events")
## event announcing that the active controller type changed
@export var _on_input_type_changed : BaseEvent

@export_group("Config")
## how far a joypad axis has to move to make the gamepad the active controller, drift and resting triggers stay below it
@export_range(0.0, 1.0) var _joypad_activation_threshold : float = 0.5:
	set(new_value):
		_joypad_activation_threshold = clampf(new_value, 0.0, 1.0)

@export_group("Processors")
## processor used while the player plays with keyboard and mouse
@export var _keyboard_mouse_processor : KeyboardAndMouseProcessor
## processor used while the player plays with a gamepad
@export var _game_pad_processor : GamePadProcessor
## processor used while the player plays with a touchscreen
@export var _touch_screen_processor : TouchScreenProcessor

## the controller type the player used last
var _last_input : InputType = InputType.NOT_SET
## the processor of that controller type
var _current_input_processor : InputInterface


## we start with the platform's default input and listen to gamepads being connected
func _ready() -> void:
	_change_input_type(_get_default_input_type())
	# we switch the controller type when a gamepad is connected or disconnected
	Input.joy_connection_changed.connect(_on_input_joy_connection_changed)


## we get the input of the player to see what controller is the player using
func _input(event: InputEvent) -> void:
	# Ignore emulated mouse events so UI buttons can finish processing touch input.
	if event.device == InputEvent.DEVICE_ID_EMULATION:
		return
	# the raw event skips the InputMap deadzone, so an axis only counts past the threshold
	var joypad_motion : InputEventJoypadMotion = event as InputEventJoypadMotion
	# if it's mouse or keyboard used
	if event is InputEventMouseMotion or event is InputEventMouseButton or event is InputEventKey:
		_change_input_type(InputType.KEYBOARD_MOUSE)
	elif (event is InputEventScreenTouch or event is InputEventScreenDrag) and _supports_touchscreen_input():
		_change_input_type(InputType.TOUCHSCREEN)
	# a pressed gamepad button is always intentional
	elif event is InputEventJoypadButton:
		_change_input_type(InputType.GAMEPAD)
	elif is_instance_valid(joypad_motion) and absf(joypad_motion.axis_value) >= _joypad_activation_threshold:
		_change_input_type(InputType.GAMEPAD)


## the move axis of the active controller
func get_input_movement() -> Vector2:
	return _current_input_processor.get_input_movement()


## where the active controller aims
func get_look_at() -> Vector2:
	return _current_input_processor.get_look_at()


## true while the shoot input of the active controller is held
func is_shot_pressed() -> bool:
	return _current_input_processor.is_shot_pressed()


## switches to the processor of the given controller type
func _change_input_type(new_input_type: InputType) -> void:
	# if we have the same input type, we don't do anything
	if _last_input == new_input_type:
		return
	# the first change has no previous processor to exit
	if _last_input != InputType.NOT_SET:
		_current_input_processor.exit_input_type()
	# we update the current input type
	_last_input = new_input_type
	# we pick the processor of that type
	match _last_input:
		InputType.GAMEPAD:
			_current_input_processor = _game_pad_processor
		InputType.KEYBOARD_MOUSE:
			_current_input_processor = _keyboard_mouse_processor
		InputType.TOUCHSCREEN:
			_current_input_processor = _touch_screen_processor
	# we call the method for start using this input type
	_current_input_processor.enter_input_type()
	# TODO: the HUD will listen to swap the button icons and the cursor
	_on_input_type_changed.emit(_last_input)


## a connected gamepad becomes the active controller, a disconnected one gives it back to keyboard and mouse
func _on_input_joy_connection_changed(_device_id: int, connected: bool) -> void:
	if connected:
		_change_input_type(InputType.GAMEPAD)
	else:
		_change_input_type(_get_default_input_type())


func _get_default_input_type() -> InputType:
	if _is_console() or not Input.get_connected_joypads().is_empty():
		return InputType.GAMEPAD
	elif OS.has_feature(_MOBILE_FEATURE):
		return InputType.TOUCHSCREEN
	return InputType.KEYBOARD_MOUSE


func _supports_touchscreen_input() -> bool:
	if OS.has_feature(_TOUCHSCREEN_FEATURE):
		return true
	# fallback
	return OS.has_feature(_MOBILE_FEATURE) or DisplayServer.is_touchscreen_available()


func _is_console() -> bool:
	return OS.has_feature(_CONSOLE_FEATURE)
