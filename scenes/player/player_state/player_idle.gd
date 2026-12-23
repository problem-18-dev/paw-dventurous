class_name PlayerIdle
extends PlayerState


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"jump"):
		finished.emit(PlayerAirJump)


func enter(_data := { }) -> void:
	player.velocity = Vector3.ZERO
	player.model.idle()


func _physics_update(_delta: float) -> void:
	_handle_movement()
	player.move_and_slide()

	if not player.is_on_floor():
		finished.emit(PlayerAirFall)


func _handle_movement() -> void:
	var direction := _get_direction()

	if not is_zero_approx(direction.length_squared()):
		finished.emit(PlayerWalk)
