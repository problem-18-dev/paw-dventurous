## Class for all states in a playable game level.
class_name GamePlayState
extends GameState


func _prepare_level() -> void:
	var claimed := game.claim_manager.get_claimed()
	game.level_loader.current_level.handle_claimed(claimed)

	var destroyable_crates := game.level_loader.current_level.get_destroyable_crates_count()
	game.crates_manager.set_destroyable_crate_count(destroyable_crates)


func _connect_level_signals() -> void:
	game.level_loader.current_level.claimed.connect(game.claim_manager.claim)
	game.level_loader.current_level.pickuppable_picked_up.connect(
		game.pickuppables_manager.handle_pick_up
	)
	game.level_loader.current_level.crate_destroyed.connect(game.crates_manager.destroy_crate)
	game.level_loader.current_level.checkpoint_reached.connect(game.checkpoint_manager.set_data)
