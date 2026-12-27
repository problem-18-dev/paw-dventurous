## Class for all states in a playable game level.
class_name GamePlayState
extends GameState


func get_persistence() -> GamePersistenceManager.PersistData:
	return game.persistence_manager.get_persistence()


func _prepare_level() -> void:
	var claimed := game.claim_manager.get_claimed()
	game.get_current_level().handle_claimed(claimed)

	var destroyable_crates := game.get_current_level().get_destroyable_crates_count()
	game.crates_manager.set_destroyable_crate_count(destroyable_crates)


func _connect_level_signals() -> void:
	game.get_current_level().claimed.connect(game.claim_manager.claim)
	game.get_current_level().pickuppable_picked_up.connect(game.pickuppables_manager.handle_pick_up)
	game.get_current_level().crate_destroyed.connect(game.crates_manager.destroy_crate)
	game.get_current_level().checkpoint_reached.connect(game.checkpoint_manager.set_data)
	game.get_current_level().intro_skipped.connect(game.current_hud.set_skip.bind(false))
	game.get_current_level().intro_finished.connect(game.current_hud.set_skip.bind(false))
	game.get_current_level().finish_reached.connect(game.particles_manager.hide_all)
