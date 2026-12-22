## Generic loading screen. Can set progress, finish, and wait.
class_name LoadingScreen
extends Control

## Emitted when the loading screen is ready to display progress.
signal screen_ready

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var loading_label: Label = %LoadingLabel
@onready var progress_bar: ProgressBar = %ProgressBar


func _ready() -> void:
	_animate_loading_text()
	animation_player.play(&"transition")
	await animation_player.animation_finished

	screen_ready.emit()


## Sets [param value] of the loading screen's [member progress_bar].
func set_progress(value: float) -> void:
	progress_bar.value = value


## Fades back out, frees itself.
func finish_and_queue_free() -> void:
	animation_player.play_backwards(&"transition")
	await animation_player.animation_finished
	queue_free()


func _animate_loading_text() -> void:
	var tween := create_tween().set_loops()
	tween.tween_method(_change_loading_dots, 1, 3, 1)


func _change_loading_dots(dots: int) -> void:
	loading_label.text = "Loading"
	loading_label.text += "".rpad(dots, ".")
