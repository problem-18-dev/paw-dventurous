class_name GamePersistenceResource
extends Resource

@export_group("Level")
@export var level := DefaultsConfig.DEFAULT_LEVEL
@export_group("Player")
@export var lives := DefaultsConfig.DEFAULT_LIVES:
	set = _set_lives
@export var score := DefaultsConfig.DEFAULT_SCORE:
	set = _set_score
@export var malpka := DefaultsConfig.DEFAULT_MALPKA:
	set = _set_malpka
@export_group("Checkpoint")
@export var checkpoint_path := DefaultsConfig.DEFAULT_CHECKPOINT_PATH
@export var checkpoint_position := DefaultsConfig.DEFAULT_CHECKPOINT_POSITION
@export_group("Claims")
@export var claimed_crates := DefaultsConfig.DEFAULT_CLAIMED_CRATES
@export var claimed_pickuppables := DefaultsConfig.DEFAULT_CLAIMED_PICKUPPABLES
@export var claimed_specials := DefaultsConfig.DEFAULT_CLAIMED_SPECIALS


func get_checkpoint() -> LevelCheckpoint.Data:
	return LevelCheckpoint.Data.new(checkpoint_path, checkpoint_position)


func get_claims() -> Dictionary[LevelConfig.Level, ClaimManager.ClaimData]:
	var result: Dictionary[LevelConfig.Level, ClaimManager.ClaimData] = { }

	for l in LevelConfig.LEVEL_STRINGS:
		var level_string: StringName = LevelConfig.LEVEL_STRINGS[l]
		var level_claim_data: ClaimManager.ClaimData = result.get_or_add(
			l as LevelConfig.Level,
			ClaimManager.ClaimData.new(),
		)

		for crate_path: NodePath in claimed_crates:
			if crate_path.get_name(0) == level_string:
				level_claim_data.add_claim(ClaimConfig.Category.CRATE, crate_path)

		for pickuppable_path: NodePath in claimed_pickuppables:
			if pickuppable_path.get_name(0) == level_string:
				level_claim_data.add_claim(ClaimConfig.Category.PICKUPPABLE, pickuppable_path)

		for special_path: NodePath in claimed_specials:
			if special_path.get_name(0) == level_string:
				level_claim_data.add_claim(ClaimConfig.Category.SPECIAL, special_path)

	return result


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
