class_name ClaimComponent
extends Node

## Emitted when claimed. Commonly used with [Level] node.
signal claimed(id: NodePath, category: ClaimConfig.Category)
## Emitted when when already claimed. Commonly used with parent node.
signal already_claimed

var _id: NodePath

@export var category: ClaimConfig.Category


func _init() -> void:
	add_to_group(GroupConfig.CLAIM)


## Set ID of this claim.
func set_id(new_id: NodePath) -> void:
	_id = new_id


## Emits [signal claimed].
func claim() -> void:
	if not _id:
		Log.err("ClaimComponent has no ID.")
		return

	claimed.emit(_id, category)


## Checks [param check_id] in given [param check_category], and emits [signal already_claimed]
## if [code]true[/code].
func check_already_claimed(check_id: NodePath, check_category: ClaimConfig.Category) -> void:
	if not _id:
		Log.err("ClaimComponent has no ID.")
		return

	var is_claimed := check_category == category and check_id == _id

	if not is_claimed:
		return

	already_claimed.emit()
