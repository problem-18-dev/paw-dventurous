@tool
class_name Explosion
extends CPUParticles3D

const UID := "uid://o53lutrltpfc"

@export_tool_button("Explode") var explode_action: Callable = play

var _particles_finished := 0

@onready var particles: Array[CPUParticles3D] = [$FireParticles, $SparkParticles, $SmokeParticles]
@onready var animation_player: AnimationPlayer = $AnimationPlayer




func _ready() -> void:
	if Engine.is_editor_hint():
		return

	_connect_particles()


func _connect_particles() -> void:
	for particle in particles:
		particle.finished.connect(_on_particle_finished)


func play() -> void:
	animation_player.play(&"explode")


func _on_particle_finished() -> void:
	if Engine.is_editor_hint():
		return

	_particles_finished += 1

	if _particles_finished >= particles.size():
		finished.emit()
