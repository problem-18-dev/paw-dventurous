## Manages level claim data.
class_name ClaimManager
extends Node

@export var game: Game

## Dictionary of claim data per [Level].
var claimed: Dictionary[LevelConfig.Level, ClaimData] = { }:
	set = set_claimed, get = get_claimed


## Claims and adds to claim data.
func claim(category: ClaimConfig.Category, path: NodePath) -> void:
	var level := game.get_current_level_id()
	var claim_data: ClaimData = claimed.get_or_add(level, ClaimData.new())
	claim_data.add_claim(category, path)


## Returns claimed data.
func get_claimed() -> Dictionary[LevelConfig.Level, ClaimData]:
	return claimed


## Returns claimed data for specific level, creates default if not found.
func get_claimed_for_level(level: LevelConfig.Level) -> ClaimData:
	return claimed.get_or_add(level, ClaimData.new())


## Sets new claim data.
func set_claimed(new_claim_data: Dictionary[LevelConfig.Level, ClaimData]) -> void:
	claimed = new_claim_data


## Clears a specific level's claim data.
func clear_for_level(level: LevelConfig.Level) -> void:
	claimed.erase(level)


## Clears claimed data.
func clear() -> void:
	claimed.clear()


class ClaimData:
	var claims: Dictionary[ClaimConfig.Category, Array] = { }


	## Adds claim of [param category] to claim data.
	func add_claim(category: ClaimConfig.Category, path: NodePath) -> void:
		var category_exists := claims.has(category)
		var path_exists := category_exists and claims[category].has(path)
		if path_exists:
			Log.warn("Claiming what's already claimed, skipping.", category, claims, path)
			return

		if category_exists:
			claims[category].append(path)
		else:
			claims.set(category, [path])


	func get_crates() -> Array:
		if not has_crates():
			return []

		return claims[ClaimConfig.Category.CRATE]


	func has_crates() -> bool:
		return claims.has(ClaimConfig.Category.CRATE)


	func has_pickuppables() -> bool:
		return claims.has(ClaimConfig.Category.PICKUPPABLE)


	func has_specials() -> bool:
		return claims.has(ClaimConfig.Category.SPECIAL)
