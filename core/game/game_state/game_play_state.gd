## Class for all states in a playable game level.
class_name GamePlayState
extends GameState


func get_persistence() -> GamePersistenceResource:
	return game.persistence_manager.get_persistence()


func _prepare_level() -> void:
	var level := game.get_current_level()
	var destroyable_crates := level.get_destroyable_crates_count()
	game.crates_manager.set_destroyable_crate_count(destroyable_crates)

	var claimed := game.claim_manager.get_claimed_for_level(game.get_current_level_id())
	level.handle_claimed(claimed)


func _connect_level_signals() -> void:
	var level := game.get_current_level()

	# Claims
	level.claimed.connect(game.claim_manager.claim)

	# Checkpoint
	level.checkpoint_reached.connect(game.save_checkpoint_reach)

	# Intro
	level.intro_skipped.connect(game.current_hud.set_skip.bind(false))
	level.intro_finished.connect(game.current_hud.set_skip.bind(false))

	# Other
	level.pickuppable_picked_up.connect(game.pickuppables_manager.handle_pick_up)
	level.crate_destroyed.connect(game.crates_manager.destroy_crate)
	level.finish_reached.connect(game.particles_manager.hide_all)
