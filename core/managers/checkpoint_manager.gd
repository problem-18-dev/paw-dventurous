class_name CheckpointManager
extends Node

var _data: LevelCheckpoint.Data


## Clear all checkpoint data.
func clear() -> void:
	_data = null


## Sets new checkpoint data. Validates on index.
## If index of new data is lower or equal to current checkpoint data, no checkpoint is registered.
func set_data(data: LevelCheckpoint.Data) -> void:
	if get_data() and data.get_index() <= _data.get_index():
		Log.warn("New checkpoint given with index lower or equal to current.")
		return

	_data = data


## Returns current checkpoint data.
func get_data() -> LevelCheckpoint.Data:
	return _data
