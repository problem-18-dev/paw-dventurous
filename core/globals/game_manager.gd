extends Node

## Emiteed when the total amount of lives has changed.
signal lives_changed(new_lives: int)
## Emitted when the lives have run out.
signal lives_expired
## Emitted when the total amount of score has changed.
signal score_changed(new_score: int)

var lives := DefaultsConfig.DEFAULT_LIVES
var score := DefaultsConfig.DEFAULT_SCORE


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


func set_score(new_score: int) -> void:
	score = new_score
	score_changed.emit(score)


func add_score(amount := 1) -> void:
	score += amount

	if score >= 100:
		score = 0
		add_life()

	score_changed.emit(score)
