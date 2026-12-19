@tool
class_name PointsCrate
extends Crate

## How many times to bounce before destruction. Remember that it's always one more than given.
@export var bounces := 4
@export var score_per_bounce := 2

var _bounces_left := bounces

@onready var _mesh_bounce: MeshBounce = $MeshBounce
@onready var _mesh: MeshInstance3D = $Mesh


func hit() -> void:
	_give_score()
	_register_bounce()


func attack() -> void:
	var drop_position := to_global(Vector3(0, _mesh.mesh.size.y / 2, 0))
	Events.particles.particle_requested.emit(ParticlesManager.Type.DEBRIS, drop_position)
	_destroy()


func _give_score() -> void:
	GameManager.add_score(score_per_bounce)


func _register_bounce() -> void:
	if _bounces_left > 0:
		_mesh_bounce.bounce()
		_bounces_left -= 1
		return

	attack()
