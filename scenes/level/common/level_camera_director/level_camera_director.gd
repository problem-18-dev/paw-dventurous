class_name LevelCameraDirector
extends Node

## [BaseLevel] Sections node that contains all the camera sections to direct.
@export var level_sections: Node3D
## Fallback camera that is always available in case nothing else can be looked at.
@export var fallback_camera: PhantomCamera3D

var _active_section: CameraSection


func _ready() -> void:
	_connect_sections()


func _connect_sections() -> void:
	for child in level_sections.get_children():
		if child is CameraSection:
			child.player_entered.connect(_on_camera_section_player_entered)
			continue

		Log.err("Attempting to connect camera section but node is not CameraSection.")


func _on_camera_section_player_entered(player: Player, camera_section: CameraSection) -> void:
	if _active_section == camera_section:
		return

	if is_instance_valid(_active_section):
		_active_section.camera.set_follow_target(null)
		_active_section.camera.priority = CameraConfig.PRIORITY_INACTIVE

	_active_section = camera_section
	_active_section.camera.set_follow_target(player)
	_active_section.camera.priority = CameraConfig.PRIORITY_ACTIVE
