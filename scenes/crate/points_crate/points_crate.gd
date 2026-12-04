@tool
class_name PointsCrate
extends Crate

## How many times to bounce before destruction. Remember that it's always one more than given.
@export var bounces := 4
@export var points_per_bounce := 2

var _bounces_left := bounces

@onready var _mesh_bounce: MeshBounce = $MeshBounce
@onready var _shape: CollisionShape3D = $Shape


func hit() -> void:
	_give_points()
	_register_bounce()


func destroy() -> void:
	var drop_position := to_global(Vector3.UP * _shape.shape.size.y / 2)
	DebrisParticles.create(drop_position)
	queue_free()


func _give_points() -> void:
	GameManager.add_points(points_per_bounce)


func _register_bounce() -> void:
	if _bounces_left > 0:
		_mesh_bounce.bounce()
		_bounces_left -= 1
		return

	destroy()
