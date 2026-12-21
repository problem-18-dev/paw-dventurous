## Utility regarding the [Game] node.
class_name GameUtils
extends Object


## [b]Deferred[/b] spawn of given [Node] in game's entities root, at given global position.
## Await if you want to wait for process_frame.
static func spawn_in_entities(node: Node, at: Vector3) -> void:
	var tree: SceneTree = Engine.get_main_loop()
	var container: Node3D = tree.get_first_node_in_group(&"entities")

	node.position = container.to_local(at)
	container.add_child.call_deferred(node)
	await tree.process_frame
