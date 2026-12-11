extends Node
class_name ProjectileVfxApplier

@export_group("Events")
## event that will be triggered when we want to apply some vfx
@export var _on_camera_shaked : BaseEvent

@export_group("References")
## projectile hurt area reference
@export var hurt_area : Hurt

@export_group("Config")
## how much trauma to apply to the camera when this projectile hits something
@export_range(0.0, 1.0) var player_camera_trauma : float = 0.5:
	set(new_value):
		player_camera_trauma = clampf(new_value, 0.0, 1.0)


func _ready() -> void:
	# we listen to the hurt area hit event, so we can apply vfx when it hits something
	hurt_area.subscribe_to_damage_dealt(_apply_vfx)


func _apply_vfx() -> void:
	_on_camera_shaked.emit(player_camera_trauma)
