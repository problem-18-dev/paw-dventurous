class_name GameState
extends State

var game: Game


func set_parent(new_parent: Node) -> void:
	assert(new_parent is Game, "Using GameState but parent isn't Game.")
	game = new_parent


func _load_level() -> void:
	# Clear current level if exists.
	if is_instance_valid(game.current_level):
		game.current_level.queue_free()
		game.current_level = null
		await game.get_tree().process_frame

	# Load new level.
	var level_to_load := game.persistence_manager.get_persistence().level
	if game.activate_override and game.override_level:
		level_to_load = game.override_level
	game.current_level = LevelConfig.get_packed_level(level_to_load).instantiate()
	game.level_root.add_child(game.current_level)

	# Prepare new level.
	var rolled_crates := game.crates_manager.get_rolled_crates()
	game.current_level.replace_random_crates(rolled_crates)


func _load_player() -> Player:
	if game.player:
		game.player.queue_free()
		game.player = null

	var checkpoint_data := game.checkpoint_manager.get_data()
	var spawn_position := checkpoint_data.get_spawn_position() if checkpoint_data \
			else game.current_level.get_initial_spawn_position()

	game.player = Player.spawn(spawn_position)
	return game.player
