@tool
class_name Explosion
extends Node3D

const UID := "uid://o53lutrltpfc"

@export_tool_button("Explode") var explode_action: Callable = _explode

var _particles_finished := 0

@onready var particles: Array[CPUParticles3D] = [$FireParticles, $SparkParticles, $SmokeParticles]
@onready var animation_player: AnimationPlayer = $AnimationPlayer


## Creates and instantly plays an explosion on given global position.
static func create(at: Vector3) -> Explosion:
	var instance: Explosion = load(UID).instantiate()

	var tree: SceneTree = Engine.get_main_loop()
	var container: Node3D = tree.get_first_node_in_group(&"effects")

	instance.position = container.to_local(at)
	container.add_child.call_deferred(instance)
	return instance


func _ready() -> void:
	if Engine.is_editor_hint():
		return

	_connect_particles()
	_explode()


func _connect_particles() -> void:
	for particle in particles:
		particle.finished.connect(_on_particle_finished, CONNECT_ONE_SHOT)


func _explode() -> void:
	animation_player.play(&"explode")


func _on_particle_finished() -> void:
	if Engine.is_editor_hint():
		return

	_particles_finished += 1

	if _particles_finished >= particles.size():
		queue_free()
