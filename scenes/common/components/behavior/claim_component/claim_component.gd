class_name ClaimComponent
extends Node

## Emitted when claimed. Commonly used with [Level] node.
signal claimed(category: ClaimConfig.Category, path: NodePath)
## Emitted when when already claimed. Commonly used with parent node.
signal already_claimed

var _path: NodePath

@export var category: ClaimConfig.Category


func _init() -> void:
	add_to_group(GroupConfig.CLAIM)


## Set path of this claim.
func set_path(new_path: NodePath) -> void:
	_path = new_path


## Emits [signal claimed].
func claim() -> void:
	if not _path:
		return

	claimed.emit(category, _path)


## Checks [param check_path] in given [param check_category], and emits [signal already_claimed]
## if [code]true[/code].
func check_already_claimed(check_path: NodePath, check_category: ClaimConfig.Category) -> void:
	if not _path:
		Log.err("ClaimComponent has no ID.")
		return

	var is_claimed := check_category == category and check_path == _path

	if not is_claimed:
		return

	already_claimed.emit()
