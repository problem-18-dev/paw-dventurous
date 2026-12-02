@tool
class_name MeshBounce
extends Node

const BOUNCE_OFFSET := Vector3(0.2, -0.2, 0.2)
const BOUNCE_DURATION := 0.2

var _bounce_tween: Tween

@export var target: Node3D
@export_group("Tween")
## Bounce offset for the tween. Positive values enlarge, negative values shrink.
@export var bounce_offset := BOUNCE_OFFSET
## The total duration of the bounce tween.
@export var bounce_duration := BOUNCE_DURATION
@export var bounce_ease: Tween.EaseType
@export var bounce_trans: Tween.TransitionType
@export_group("")
@export_tool_button("Bounce") var bounce_action: Callable = bounce


func _get_configuration_warnings() -> PackedStringArray:
	if not target:
		return ["Must have a Node3D target assigned."]
	return []


## Tweens the bounce of [member target].
func bounce() -> void:
	if _bounce_tween:
		_bounce_tween.kill()

	var base_scale := target.scale
	var target_scale := target.scale + bounce_offset
	_bounce_tween = create_tween().set_ease(bounce_ease).set_trans(bounce_trans)
	_bounce_tween.tween_property(target, "scale", target_scale, bounce_duration / 2)
	_bounce_tween.tween_property(target, "scale", base_scale, bounce_duration / 2)
