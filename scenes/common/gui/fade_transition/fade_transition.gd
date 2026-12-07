class_name FadeTransition
extends Control

signal faded_in
signal faded_out

@onready var _animation_player: AnimationPlayer = $AnimationPlayer


func fade_in() -> void:
	_animation_player.play(&"fade")
	await _animation_player.animation_finished
	faded_in.emit()


func fade_out() -> void:
	_animation_player.play_backwards(&"fade")
	await _animation_player.animation_finished
	faded_out.emit()
