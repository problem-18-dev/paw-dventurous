## Handles all things related to saving persistent game state.
class_name GamePersistenceManager
extends Node

const GAME_PERSISTENCE_FILE_PATH := &"user://game_persistence.cfg"

const LEVEL_KEY := &"level"
const LIVES_KEY := &"lives"
const SCORE_KEY := &"score"
const GAME_SECTION := &"Game"

var _config := ConfigFile.new()
var _persistence_data: PersistData


## Returns [code]true[/code] if game persistence exists. Useful for stuff like "continue".
static func game_persistence_exists() -> bool:
	return FileAccess.file_exists(GAME_PERSISTENCE_FILE_PATH)


## Clears any game persistence, does nothing if it doesn't exist.
static func clear_persistence() -> void:
	if not game_persistence_exists():
		return

	var err := DirAccess.remove_absolute(GAME_PERSISTENCE_FILE_PATH)
	if err != OK:
		Log.err("Clearing persistence failed", error_string(err))


## Saves game persistence data.
func save_persistence(level: LevelConfig.Level, lives: int, score: int) -> void:
	_config.set_value(GAME_SECTION, LEVEL_KEY, level)
	_config.set_value(GAME_SECTION, LIVES_KEY, lives)
	_config.set_value(GAME_SECTION, SCORE_KEY, score)
	var persisted := _config.save(GAME_PERSISTENCE_FILE_PATH)

	if persisted != OK:
		Log.err("Saving persistence failed.")
		return

	_persistence_data = PersistData.new(level, lives, score)


## Loads game persistence data.
func load_persistence() -> void:
	var loaded := _config.load(GAME_PERSISTENCE_FILE_PATH)

	if loaded != OK:
		Log.info("No persistence file found.")
		save_persistence(
			LevelConfig.Level.LEVEL_ONE,
			GameManager.DEFAULT_LIVES,
			GameManager.DEFAULT_POINTS,
		)
		return

	var level: LevelConfig.Level = _config.get_value(GAME_SECTION, LEVEL_KEY)
	var lives: int = _config.get_value(GAME_SECTION, LIVES_KEY)
	var score: int = _config.get_value(GAME_SECTION, SCORE_KEY)

	_persistence_data = PersistData.new(level, lives, score)


func get_persistence() -> PersistData:
	return _persistence_data


class PersistData:
	var level: LevelConfig.Level
	var lives: int
	var score: int


	func _init(_level: LevelConfig.Level, _lives: int, _score: int) -> void:
		set_level(_level)
		set_lives(_lives)
		set_score(_score)


	func set_level(_level: LevelConfig.Level) -> void:
		var level_valid := (
			level is LevelConfig.Level and _level >= 0 and _level < LevelConfig.Level.size()
		)

		if not level_valid:
			Log.debug("Persisted level is not valid, defaulting.")

		level = _level if level_valid else LevelConfig.Level.LEVEL_ONE


	func set_lives(_lives: int) -> void:
		var lives_valid := _lives >= 0 and _lives < 10000

		if not lives_valid:
			Log.debug("Persisted lives are not valid, defaulting.")

		lives = _lives if lives_valid else GameManager.DEFAULT_LIVES


	func set_score(_score: int) -> void:
		var score_valid := _score >= 0 and _score < 100

		if not score_valid:
			Log.debug("Persisted score is not valid, defaulting.")

		score = _score if score_valid else GameManager.DEFAULT_POINTS
