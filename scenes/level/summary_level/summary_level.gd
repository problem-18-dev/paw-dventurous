class_name SummaryLevel
extends Node3D

## Emitted when the summary has fully been shown to the player.
signal ready_to_continue

@onready var _animation_player: AnimationPlayer = $AnimationPlayer


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"jump"):
		_move_on()


func _move_on() -> void:
	if _animation_player.is_playing():
		_animation_player.play(&"RESET")
		return

	ready_to_continue.emit()
