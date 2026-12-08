## Class for all states in a playable game level.
class_name GamePlayState
extends GameState


func _prepare_level() -> void:
	var rolled_crates := game.crates_manager.get_rolled_crates()
	game.current_level.replace_random_crates(rolled_crates)


func _connect_level_signals() -> void:
	game.current_level.pickuppable_picked_up.connect(game.pickuppables_manager.handle_pick_up)
	game.current_level.crate_destroyed.connect(game.crates_manager.add_destroyed_crate)
	game.current_level.random_crate_rolled.connect(game.crates_manager.mark_crate_rolled)
	game.current_level.checkpoint_reached.connect(game.checkpoint_manager.set_data)
