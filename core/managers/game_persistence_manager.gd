## Handles all things related to saving persistent game state.
class_name GamePersistenceManager
extends Node

const GAME_PERSISTENCE_FILE_PATH := &"user://game_persistence.cfg"

const LEVEL_KEY := &"level"
const LIVES_KEY := &"lives"
const SCORE_KEY := &"score"
const MALPKA_KEY := &"malpka"
const PICKUPPABLES_KEY := &"pickuppables"
const CRATES_KEY := &"crates"
const GAME_SECTION := &"game"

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
func save_persistence(
	level: LevelConfig.Level,
	lives: int,
	score: int,
	malpka := false,
	claim: Dictionary[ClaimConfig.Category, ClaimManager.ClaimList] = { },
) -> void:
	var config := ConfigFile.new()
	config.set_value(GAME_SECTION, LIVES_KEY, lives)
	config.set_value(GAME_SECTION, SCORE_KEY, score)
	config.set_value(GAME_SECTION, LEVEL_KEY, level)
	config.set_value(GAME_SECTION, MALPKA_KEY, malpka)

	var pickuppables: Array[NodePath]
	if claim.has(ClaimConfig.Category.PICKUPPABLE):
		pickuppables = claim.get(ClaimConfig.Category.PICKUPPABLE).claims
		config.set_value(GAME_SECTION, PICKUPPABLES_KEY, pickuppables)

	var crates: Array[NodePath]
	if claim.has(ClaimConfig.Category.CRATE):
		crates = claim.get(ClaimConfig.Category.CRATE).claims
		config.set_value(GAME_SECTION, CRATES_KEY, crates)

	var persisted := config.save(GAME_PERSISTENCE_FILE_PATH)

	if persisted != OK:
		Log.err("Saving persistence failed.")
		return

	_persistence_data = PersistData.new(level, lives, score, malpka, pickuppables, crates)


## Loads game persistence data.
func load_persistence() -> void:
	var config := ConfigFile.new()
	var loaded := config.load(GAME_PERSISTENCE_FILE_PATH)

	if loaded != OK:
		_persistence_data = null
		Log.info("No persistence file found.")
		return

	var level: LevelConfig.Level = config.get_value(
		GAME_SECTION,
		LEVEL_KEY,
		DefaultsConfig.DEFAULT_LEVEL,
	)
	var lives: int = config.get_value(GAME_SECTION, LIVES_KEY, DefaultsConfig.DEFAULT_LIVES)
	var score: int = config.get_value(GAME_SECTION, SCORE_KEY, DefaultsConfig.DEFAULT_SCORE)
	var malpka: bool = config.get_value(GAME_SECTION, MALPKA_KEY, DefaultsConfig.DEFAULT_MALPKA)

	var pickuppables: Array[NodePath] = []
	if config.has_section_key(GAME_SECTION, PICKUPPABLES_KEY):
		for p: NodePath in config.get_value(GAME_SECTION, PICKUPPABLES_KEY, []):
			pickuppables.append(p)

	var crates: Array[NodePath] = []
	if config.has_section_key(GAME_SECTION, CRATES_KEY):
		for p: NodePath in config.get_value(GAME_SECTION, CRATES_KEY, []):
			crates.append(p)

	_persistence_data = PersistData.new(level, lives, score, malpka, pickuppables, crates)


func get_persistence() -> PersistData:
	return _persistence_data


class PersistData:
	var level: LevelConfig.Level
	var lives: int
	var score: int
	var malpka: bool
	var pickuppables: Array[NodePath]
	var crates: Array[NodePath]


	func _init(
		_level: LevelConfig.Level,
		_lives: int,
		_score: int,
		_malpka: bool,
		_pickuppables: Array[NodePath],
		_crates: Array[NodePath],
	) -> void:
		_set_level(_level)
		_set_lives(_lives)
		_set_score(_score)
		_set_malpka(_malpka)
		_set_pickuppables(_pickuppables)
		_set_crates(_crates)


	func _set_level(_level: LevelConfig.Level) -> void:
		var level_valid := (
			_level is LevelConfig.Level and _level >= 0 and _level < LevelConfig.Level.size()
		)

		if not level_valid:
			Log.debug("Persisted level is not valid, defaulting.")

		level = _level if level_valid else LevelConfig.Level.LEVEL_ONE


	func _set_lives(_lives: int) -> void:
		var lives_valid := _lives >= 0 and _lives < 10000

		if not lives_valid:
			Log.debug("Persisted lives are not valid, defaulting.")

		lives = _lives if lives_valid else DefaultsConfig.DEFAULT_LIVES


	func _set_score(_score: int) -> void:
		var score_valid := _score >= 0 and _score < 100

		if not score_valid:
			Log.debug("Persisted score is not valid, defaulting.")

		score = _score if score_valid else DefaultsConfig.DEFAULT_SCORE


	func _set_malpka(_malpka: bool) -> void:
		var malpka_valid := _malpka is bool

		if not malpka_valid:
			Log.debug("Persisted malpka is not valid, defaulting.")

		malpka = _malpka if malpka_valid else DefaultsConfig.DEFAULT_MALPKA


	func _set_pickuppables(_pickuppables: Array[NodePath]) -> void:
		pickuppables = _pickuppables


	func _set_crates(_crates: Array[NodePath]) -> void:
		crates = _crates
