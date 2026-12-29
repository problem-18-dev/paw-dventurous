## Handles all things related to the level's crates.
class_name CratesManager
extends Node

var _destroyable_crates_count := 0
var _destroyed_crates_count := 0


## Sets the count of the level's [b]destroyable[/b] crates.
func set_destroyable_crate_count(count: int) -> void:
	_destroyable_crates_count = count


## Returns amount of the level's destroyable crates
func get_destroyable_crate_count() -> int:
	return _destroyable_crates_count


## Adds to the count of [b]destroyed[/b] crates.
func destroy_crate() -> void:
	_destroyed_crates_count += 1


## Sets the count of the level's [b]destroyed[/b] crates.
func set_destroyed_crate_count(count: int) -> void:
	_destroyed_crates_count = count


## Returns amount of crates destroyed.
func get_destroyed_crate_count() -> int:
	return _destroyed_crates_count


## Reset the counts of destroyable crates.
func reset_destroyable_crate_counts() -> void:
	_destroyable_crates_count = 0
	_destroyed_crates_count = 0
