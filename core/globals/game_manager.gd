extends Node

## Emiteed when the total amount of lives has changed.
signal lives_changed(new_lives: int)
## Emitted when the lives have run out.
signal lives_expired
## Emitted when the total amount of points has changed.
signal points_changed(new_points: int)

var _lives := 5
var _points := 99


func add_life() -> void:
	_lives += 1
	lives_changed.emit(_lives)


func take_life() -> void:
	_lives -= 1
	lives_changed.emit(_lives)

	if _lives < 0:
		lives_expired.emit()


func add_points(amount := 1) -> void:
	_points += amount

	if _points >= 100:
		_points = 0
		add_life()

	points_changed.emit(_points)
