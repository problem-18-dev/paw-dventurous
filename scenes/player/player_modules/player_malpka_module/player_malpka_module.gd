class_name PlayerMalpkaModule
extends Node

## Marker for [Malpka] to follow.
@export var follow_marker: Marker3D

var _is_active := false
var _malpka: Malpka


## Activates Malpka protection
func activate() -> void:
	_is_active = true

	var malpka: Malpka = load(Malpka.UID).instantiate()
	add_child(malpka)

	_malpka = malpka
	_malpka.setup(follow_marker, follow_marker.global_transform)


## Deactivates Malpka protection
func deactivate() -> void:
	if not _is_active or not is_instance_valid(_malpka):
		return

	_is_active = false
	_malpka.queue_free()
	_malpka = null


## Returns [code]true[/code] if [Malpka] is active.
func is_active() -> bool:
	return _is_active
