@tool
class_name CameraSection
extends Node3D

## Emitted when the player has entered this section.
signal player_entered(player: Player, section: CameraSection)
## Emitted when the player has exited this section.
signal player_exited(player: Player, section: CameraSection)

const COLLISION_LAYER_PLAYER := 1

@export var config_resource: CameraSectionConfigResource:
	set(value):
		config_resource = value
		update_configuration_warnings()

var camera: PhantomCamera3D

var _area: Area3D
var _path: Path3D

@onready var _offset_handler: CameraSectionOffsetHandler = $CameraSectionOffsetHandler


func _ready() -> void:
	if not config_resource:
		return

	_area = $Area3D
	_path = $Path3D
	camera = $PhantomCamera3D

	_setup_camera()
	_setup_area()
	_setup_offset_handler()


func _get_configuration_warnings() -> PackedStringArray:
	var errors: PackedStringArray = []

	if find_children("*", "Area3D").is_empty():
		errors.append("Camera section must have an Area3D.")

	if find_children("*", "Path3D").is_empty():
		errors.append("Camera section must have a Path3D.")

	if find_children("*", "PhantomCamera3D").is_empty():
		errors.append("Camera section must have a PhantomCamera3D.")

	if not config_resource:
		errors.append("No config resource set.")

	return errors


## Resets the offset to section's base offset.
func reset_offset() -> void:
	_offset_handler.reset()


func _setup_camera() -> void:
	camera.tween_on_load = false
	camera.priority = CameraConfig.PRIORITY_READY
	camera.follow_path = _path

	# Follow
	camera.follow_mode = PhantomCamera3D.FollowMode.PATH
	camera.follow_offset = config_resource.follow_offset

	# Look at
	camera.look_at_damping = config_resource.look_at_damping
	camera.look_at_damping_value = config_resource.look_at_damping_value
	camera.look_at_mode = config_resource.look_at_mode
	camera.look_at_offset = config_resource.look_at_offset

	# Rotation
	camera.rotation_degrees = config_resource.rotation_degrees

	# Noise
	camera.set_noise_emitter_layer_value(1, true)

	camera.reset_physics_interpolation()


func _setup_area() -> void:
	_area.collision_layer = 0
	_area.collision_mask = COLLISION_LAYER_PLAYER
	_area.monitorable = false
	_area.input_ray_pickable = false
	_area.body_entered.connect(player_entered.emit.bind(self))
	_area.body_exited.connect(player_exited.emit.bind(self))


func _setup_offset_handler() -> void:
	if Engine.is_editor_hint():
		return

	_offset_handler.set_base_offset(config_resource.follow_offset)
