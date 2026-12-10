class_name PickuppableUtils
extends Object


static func drop(type: PickuppableConfig.Type, at: Vector3) -> HussPickuppable:
	return create(type, at, true)


## Static factory, returns a [Pickuppable].
## [param type] defines what to spawn, [param at] defines the global position,
## [param launch] defines whether to give it quick invincibility
## and a launch (like from a crate).
static func create(type: PickuppableConfig.Type, at: Vector3, launch := false) -> HussPickuppable:
	var instance: HussPickuppable = load(PickuppableConfig.HUSS_PICKUPPABLE_UID).instantiate()
	instance.data = PickuppableConfig.get_pickuppable_data(type)
	instance.launch_on_ready = launch

	var tree: SceneTree = Engine.get_main_loop()
	var container: Node3D = tree.get_first_node_in_group(&"pickuppables")

	instance.position = container.to_local(at)
	container.add_child.call_deferred(instance)
	return instance
