extends Node

## Emiteed when the total amount of lives has changed.
signal lives_changed(new_lives: int)
## Emitted when the lives have run out.
signal lives_expired
## Emitted when the total amount of points has changed.
signal points_changed(new_points: int)

const DEFAULT_LIVES := 3
const DEFAULT_POINTS := 0
const DEFAULT_TENNIS_BALLS := 0

var lives := DEFAULT_LIVES
var points := DEFAULT_POINTS
var tennis_balls := DEFAULT_TENNIS_BALLS


func set_lives(new_lives: int) -> void:
	lives = new_lives
	lives_changed.emit(lives)


func add_life() -> void:
	lives += 1
	lives_changed.emit(lives)


func take_life() -> void:
	lives -= 1
	lives_changed.emit(lives)

	if lives < 0:
		lives_expired.emit()


func set_points(new_points: int) -> void:
	points = new_points
	points_changed.emit(points)


func add_points(amount := 1) -> void:
	points += amount

	if points >= 100:
		points = 0
		add_life()

	points_changed.emit(points)
