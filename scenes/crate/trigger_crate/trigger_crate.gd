@tool
class_name TriggerCrate
extends Crate

## Emitted when the crate has been triggered.
signal triggered
## Emitted when the crate's trigger expired. Only useful if retriggerable.
signal expired

## Whether the crate can be triggered again after [member trigger_duration].
@export var retriggerable := false
## How long the crate's trigger lasts, only useful if [member retriggerable]
## is set to [code]true[/code].
@export var trigger_duration := 10.0

var _triggered := false

@onready var _mesh_bounce: MeshBounce = $MeshBounce
@onready var _time_labels: Node3D = $TimeLabels


# Triggered crates should not bounce.
func can_bounce_player() -> bool:
	return not _triggered


func can_be_destroyed() -> bool:
	return false


func hit() -> void:
	attack()


func attack() -> void:
	if _triggered:
		return

	_triggered = true
	_mesh_bounce.bounce()
	_time_labels.hide()
	triggered.emit()

	if retriggerable and trigger_duration > 0:
		await get_tree().create_timer(trigger_duration, false).timeout
		_reset_trigger()


func _reset_trigger() -> void:
	_triggered = false
	_time_labels.show()
	expired.emit()
