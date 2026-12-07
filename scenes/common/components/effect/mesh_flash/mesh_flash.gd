@tool
class_name MeshFlash
extends Node

## Which meshes to flash. Each mesh must have a flash material in next pass.
@export var target_meshes: Array[MeshInstance3D]
## Which color to use for the flash.
@export var flash_color := Color.WHITE
@export_group("Tween")
@export var ease_type := Tween.EaseType.EASE_IN_OUT
@export var trans_type := Tween.TransitionType.TRANS_LINEAR
@export var duration := 1.5
@export_group("")
@export_tool_button("Flash") var flash_action: Callable = flash

var _tween: Tween


func _ready() -> void:
	flash()


func flash() -> void:
	_kill_tween()

	_tween = create_tween().set_parallel(true).set_ease(ease_type).set_trans(trans_type)
	for mesh in target_meshes:
		var flash_mat := mesh.get_active_material(0).next_pass

		if not flash_mat:
			continue

		flash_mat.set("shader_parameter/custom_color", flash_color)
		_tween.tween_property(flash_mat, "shader_parameter/flash", 1.0, duration / 2)
		_tween.tween_property(flash_mat, "shader_parameter/flash", 0, duration / 2)


func _kill_tween() -> void:
	if _tween:
		_tween.kill()
