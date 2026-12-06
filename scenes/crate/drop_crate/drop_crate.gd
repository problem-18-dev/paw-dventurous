@tool
class_name DropCrate
extends Crate

## Emitted when the crate has dropped a [Pickuppable].
signal dropped(type: PickuppableConfig.Type)

@export var drop_crate_data: DropCrateResource

@onready var _mesh: MeshInstance3D = $Mesh


func _ready() -> void:
	super()
	_apply_data()


func hit() -> void:
	destroy()


func destroy() -> void:
	var drop_position := to_global(Vector3(0, _mesh.mesh.size.y / 2, 0))

	DebrisParticles.create(drop_position)
	PickuppableUtils.drop(drop_crate_data.drop_type, drop_position)
	dropped.emit(drop_crate_data.drop_type)
	queue_free()


func _apply_data() -> void:
	if not drop_crate_data:
		return

	_mesh.mesh = drop_crate_data.mesh
