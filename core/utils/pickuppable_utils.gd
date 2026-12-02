class_name PickuppableUtils
extends Object


static func drop(type: PickuppableConfig.Type, at: Vector3, launch := true) -> void:
	Pickuppable.create(type, at, launch)
