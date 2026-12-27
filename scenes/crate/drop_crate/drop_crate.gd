@tool
class_name DropCrate
extends Crate

@export var drop_crate_data: DropCrateResource

@onready var _mesh: MeshInstance3D = $Mesh


func _ready() -> void:
	super()
	_apply_data()


func hit() -> void:
	attack()


func attack() -> void:
	var drop_position := to_global(Vector3(0, _mesh.mesh.size.y / 2, 0))
	Events.particles.particle_requested.emit(ParticlesManager.Type.DEBRIS, drop_position)
	PickuppableUtils.drop(drop_crate_data.drop_type, drop_position)
	_destroy()


func _apply_data() -> void:
	if not drop_crate_data:
		if not Engine.is_editor_hint():
			assert(false, "No drop crate data assigned.")

		return

	_mesh.mesh = drop_crate_data.mesh
