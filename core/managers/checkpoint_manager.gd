class_name CheckpointManager
extends Node

var _data: LevelCheckpoint.Data


## Clear all checkpoint data.
func clear() -> void:
	_data = null


## Sets new checkpoint data. Validates on path.
## If path of new data is equal to current checkpoint data, no checkpoint is registered.
## [br]Returns [code]true[/code] if saaving was successful.
func set_data(data: LevelCheckpoint.Data) -> bool:
	if get_data() and data.get_path() == _data.get_path():
		Log.warn("New checkpoint given with path equal to current.")
		return false

	_data = data
	return true


## Returns current checkpoint data.
func get_data() -> LevelCheckpoint.Data:
	return _data
