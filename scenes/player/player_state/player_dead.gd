class_name PlayerDead
extends PlayerState

enum Cause {
	FALL,
	KILL,
}


func enter(data := { }) -> void:
	var cause: Cause = data.get("cause")
	_die(cause)


func _die(cause: Cause) -> void:
	match cause:
		Cause.FALL:
			_die_from_fall()
		_:
			_die_from_kill()

	player.died.emit()


func _die_from_fall() -> void:
	# Play death sound
	player.model.fall()


func _die_from_kill() -> void:
	# Play death sound
	player.model.die()
