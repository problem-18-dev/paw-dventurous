class_name GameState
extends State

var game: Game


func set_parent(new_parent: Node) -> void:
	assert(new_parent is Game, "Using GameState but parent isn't Game.")
	game = new_parent
