@tool
class_name Explosion
extends CPUParticles3D

const UID := "uid://o53lutrltpfc"

@export_tool_button(
	"Explode"
) var explode_action: Callable = func() -> void:
	play()
	for particle in _particles:
		particle.restart()

var _particles_finished := 0

@onready var _particles: Array[CPUParticles3D] = [$FireParticles, $SparkParticles, $SmokeParticles]
@onready var _animation_player: AnimationPlayer = $AnimationPlayer
@onready var _hitbox: Hitbox3D = $Hitbox3D


func _ready() -> void:
	if Engine.is_editor_hint():
		return

	_connect_particles()


func play() -> void:
	_animation_player.play(&"explode")


## Stops emitting without emitting [signal finished].
func stop() -> void:
	_animation_player.play(&"RESET")


func _connect_particles() -> void:
	for particle in _particles:
		particle.finished.connect(_on_particle_finished)


func _finish() -> void:
	_animation_player.play(&"RESET")
	finished.emit()


func _on_particle_finished() -> void:
	if Engine.is_editor_hint():
		return

	_particles_finished += 1

	if _particles_finished >= _particles.size():
		_finish()


func _on_visible_on_screen_enabler_3d_screen_exited() -> void:
	_finish()
