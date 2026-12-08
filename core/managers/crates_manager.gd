## Handles all things related to the level's crates.
class_name CratesManager
extends Node

var _crates_destroyed := 0
var _random_crates_rolled: Array[StringName]


## Adds to the count of crates destroyed.
func add_destroyed_crate() -> void:
	_crates_destroyed += 1


## Marks [RandomCrate] with [param crate_id] as rolled.
func mark_crate_rolled(crate_id: StringName) -> void:
	_random_crates_rolled.append(crate_id)


## Returns array of rolled [RandomCrate].
func get_rolled_crates() -> Array[StringName]:
	return _random_crates_rolled


## Resets rolled random crates.
func clear() -> void:
	_crates_destroyed = 0
	_random_crates_rolled.clear()
