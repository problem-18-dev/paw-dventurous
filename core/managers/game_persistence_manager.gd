## Handles all things related to saving persistent game state.
class_name GamePersistenceManager
extends Node

var _current_data: GamePersistenceResource
var _config := ConfigFile.new()


func _ready() -> void:
	_load_data()


## Returns [code]true[/code] if game persistence exists. Useful for stuff like "continue".
static func persistence_exists() -> bool:
	return FileAccess.file_exists(PersistenceConfig.PERSISTENCE_FILE_PATH)


## Clears any game persistence, does nothing if it doesn't exist.
static func clear_persistence() -> void:
	if not persistence_exists():
		return

	var err := DirAccess.remove_absolute(PersistenceConfig.PERSISTENCE_FILE_PATH)
	if err != OK:
		Log.err("Clearing persistence failed", error_string(err))


## Returns loaded persist data.
func get_persistence() -> GamePersistenceResource:
	return _current_data


## Saves player to persist data.
func save_player(lives: int, score: int, malpka: bool) -> void:
	_config.set_value(PersistenceConfig.PLAYER_SECTION, PersistenceConfig.LIVES_KEY, lives)
	_config.set_value(PersistenceConfig.PLAYER_SECTION, PersistenceConfig.SCORE_KEY, score)
	_config.set_value(PersistenceConfig.PLAYER_SECTION, PersistenceConfig.MALPKA_KEY, malpka)
	_config.save(PersistenceConfig.PERSISTENCE_FILE_PATH)

	var data := _get_or_load_data()
	data.lives = lives
	data.score = score
	data.malpka = malpka


## Saves level to persist data.
func save_level(level: LevelConfig.Level) -> void:
	_config.set_value(PersistenceConfig.LEVEL_SECTION, PersistenceConfig.LEVEL_KEY, level)
	_config.save(PersistenceConfig.PERSISTENCE_FILE_PATH)

	var data := _get_or_load_data()
	data.level = level


## Saves claims to persist data.
func save_claims(claim_data: Dictionary[LevelConfig.Level, ClaimManager.ClaimData]) -> void:
	var crates := []
	var pickuppables := []
	var specials := []
	var data := _get_or_load_data()

	for level in claim_data:
		var level_claim_data := claim_data[level]

		if level_claim_data.has_crates():
			crates.append_array(claim_data[level].claims[ClaimConfig.Category.CRATE])

		if level_claim_data.has_pickuppables():
			pickuppables.append_array(claim_data[level].claims[ClaimConfig.Category.PICKUPPABLE])

		if level_claim_data.has_specials():
			specials.append_array(claim_data[level].claims[ClaimConfig.Category.SPECIAL])

	var is_empty := crates.is_empty() and pickuppables.is_empty() and specials.is_empty()
	if is_empty and _config.has_section(PersistenceConfig.CLAIMS_SECTION):
		_config.erase_section(PersistenceConfig.CLAIMS_SECTION)
	else:
		_config.set_value(
			PersistenceConfig.CLAIMS_SECTION,
			PersistenceConfig.CLAIMS_CRATES_KEY,
			crates,
		)
		_config.set_value(
			PersistenceConfig.CLAIMS_SECTION,
			PersistenceConfig.CLAIMS_PICKUPPABLES_KEY,
			pickuppables,
		)
		_config.set_value(
			PersistenceConfig.CLAIMS_SECTION,
			PersistenceConfig.CLAIMS_SPECIALS_KEY,
			specials,
		)
	_config.save(PersistenceConfig.PERSISTENCE_FILE_PATH)

	data.claimed_crates = crates
	data.claimed_pickuppables = pickuppables
	data.claimed_specials = specials


## Saves checkpoint to persist data.
func save_checkpoint(checkpoint: LevelCheckpoint.Data) -> void:
	_config.set_value(
		PersistenceConfig.CHECKPOINT_SECTION,
		PersistenceConfig.CHECKPOINT_POSITION_KEY,
		checkpoint.get_spawn_position(),
	)
	_config.set_value(
		PersistenceConfig.CHECKPOINT_SECTION,
		PersistenceConfig.CHECKPOINT_PATH_KEY,
		checkpoint.get_path(),
	)

	_config.save(PersistenceConfig.PERSISTENCE_FILE_PATH)

	var data := _get_or_load_data()
	data.checkpoint_position = checkpoint.get_spawn_position()
	data.checkpoint_path = checkpoint.get_path()


## Clears any checkpoint data if it exists.
func clear_checkpoint() -> void:
	if not _config.has_section(PersistenceConfig.CHECKPOINT_SECTION):
		return

	_config.erase_section(PersistenceConfig.CHECKPOINT_SECTION)
	_config.save(PersistenceConfig.PERSISTENCE_FILE_PATH)

	var data := _get_or_load_data()
	data.checkpoint_path = DefaultsConfig.DEFAULT_CHECKPOINT_PATH
	data.checkpoint_position = DefaultsConfig.DEFAULT_CHECKPOINT_POSITION


func _get_or_load_data() -> GamePersistenceResource:
	if not _current_data or not is_instance_valid(_current_data):
		_load_data()

	return _current_data


func _load_data() -> void:
	var loaded := _config.load(PersistenceConfig.PERSISTENCE_FILE_PATH)

	var loaded_data := GamePersistenceResource.new()

	if loaded != OK:
		Log.pr("No pre-existing persistence data, defaulting.")
		_current_data = loaded_data
		return

	var lives: int = _config.get_value(
		PersistenceConfig.PLAYER_SECTION,
		PersistenceConfig.LIVES_KEY,
		DefaultsConfig.DEFAULT_LIVES,
	)
	var score: int = _config.get_value(
		PersistenceConfig.PLAYER_SECTION,
		PersistenceConfig.SCORE_KEY,
		DefaultsConfig.DEFAULT_SCORE,
	)
	var malpka: bool = _config.get_value(
		PersistenceConfig.PLAYER_SECTION,
		PersistenceConfig.MALPKA_KEY,
		DefaultsConfig.DEFAULT_MALPKA,
	)
	var level: LevelConfig.Level = _config.get_value(
		PersistenceConfig.LEVEL_SECTION,
		PersistenceConfig.LEVEL_KEY,
		DefaultsConfig.DEFAULT_LEVEL,
	)
	var checkpoint_position: Vector3 = _config.get_value(
		PersistenceConfig.CHECKPOINT_SECTION,
		PersistenceConfig.CHECKPOINT_POSITION_KEY,
		DefaultsConfig.DEFAULT_CHECKPOINT_POSITION,
	)
	var checkpoint_path: NodePath = _config.get_value(
		PersistenceConfig.CHECKPOINT_SECTION,
		PersistenceConfig.CHECKPOINT_PATH_KEY,
		DefaultsConfig.DEFAULT_CHECKPOINT_PATH,
	)
	var claimed_crates: Array = _config.get_value(
		PersistenceConfig.CLAIMS_SECTION,
		PersistenceConfig.CLAIMS_CRATES_KEY,
		DefaultsConfig.DEFAULT_CLAIMED_CRATES,
	)
	var claimed_pickuppables: Array = _config.get_value(
		PersistenceConfig.CLAIMS_SECTION,
		PersistenceConfig.CLAIMS_PICKUPPABLES_KEY,
		DefaultsConfig.DEFAULT_CLAIMED_PICKUPPABLES,
	)
	var claimed_specials: Array = _config.get_value(
		PersistenceConfig.CLAIMS_SECTION,
		PersistenceConfig.CLAIMS_SPECIALS_KEY,
		DefaultsConfig.DEFAULT_CLAIMED_SPECIALS,
	)

	loaded_data.lives = lives
	loaded_data.score = score
	loaded_data.malpka = malpka
	loaded_data.level = level
	loaded_data.checkpoint_position = checkpoint_position
	loaded_data.checkpoint_path = checkpoint_path
	loaded_data.claimed_crates = claimed_crates
	loaded_data.claimed_pickuppables = claimed_pickuppables
	loaded_data.claimed_specials = claimed_specials

	Log.pr("Loaded pre-existing data", loaded_data)
	_current_data = loaded_data
