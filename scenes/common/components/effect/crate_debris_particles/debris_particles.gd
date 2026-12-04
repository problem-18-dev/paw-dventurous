@tool
class_name DebrisParticles
extends CPUParticles3D

const UID := "uid://qw6i7q61htyo"

@export_tool_button("Play") var play_action: Callable = _play


## Creates and instantly plays an explosion on given global position.
static func create(at: Vector3) -> DebrisParticles:
	var instance: DebrisParticles = load(UID).instantiate()

	var tree: SceneTree = Engine.get_main_loop()
	var container: Node3D = tree.get_first_node_in_group(&"effects")

	instance.position = container.to_local(at)
	container.add_child.call_deferred(instance)
	return instance


func _ready() -> void:
	if Engine.is_editor_hint():
		return

	_play()


func _play() -> void:
	emitting = true
	await finished
	queue_free()
