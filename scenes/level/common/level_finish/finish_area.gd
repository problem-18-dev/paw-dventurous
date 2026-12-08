extends Area3D

signal player_arrived

@onready var finish_marker: Marker3D = %FinishMarker
@onready var camera: PhantomCamera3D = $PhantomCamera3D


func _ready() -> void:
	camera.priority = CameraConfig.PRIORITY_READY


func _on_body_entered(player: Player) -> void:
	Log.info("Player finished the level!", player)
	player.finish_at(finish_marker.global_position)
	camera.priority = CameraConfig.PRIORITY_FINISH
