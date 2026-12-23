class_name ParticlesManager
extends Node

enum Type {
	DEBRIS,
	EXPLOSION,
}

const PARTICLES_PER_TYPE := 5

## Where to spawn the particles.
@export var spawn_target: Node
## Which scenes to use for which type of particle.
@export var scenes: Dictionary[Type, PackedScene]

var _all_particles: Array[CPUParticles3D]
var _available_particles: Dictionary[Type, Array]


func _init() -> void:
	Events.particles.particle_requested.connect(request_particle)


func _ready() -> void:
	_instantiate_scenes()


## Requests a particle of given [param type] at given [param at].
## Only will work if any particles are available.
func request_particle(type: Type, at: Vector3) -> void:
	var available := _available_particles[type]

	if available.is_empty():
		Log.info("No available particles of type", type)
		return

	var particle: CPUParticles3D = available.pop_back()
	particle.global_position = at
	particle.show()
	particle.play()


## Plays all cached particles at given global position. Useful for preloading.
func play_all(at: Vector3) -> void:
	for particle in _all_particles:
		if particle is not CPUParticles3D:
			Log.err("Play all particles, yet one of them is not CPUParticles3D.")
			continue

		particle.global_position = at
		particle.show()
		particle.play()


func hide_all() -> void:
	for particle in _all_particles:
		particle.hide()


func _instantiate_scenes() -> void:
	for type: Type in Type.values():
		for p in PARTICLES_PER_TYPE:
			var particle: CPUParticles3D = scenes[type].instantiate()
			particle.finished.connect(_on_particles_finished.bind(type, particle))
			spawn_target.add_child(particle)
			particle.hide()

			_all_particles.append(particle)
			if _available_particles.has(type):
				_available_particles[type].append(particle)
			else:
				_available_particles[type] = [particle]


func _on_particles_finished(type: Type, particle: CPUParticles3D) -> void:
	particle.hide()

	var list := _available_particles[type]
	if list.has(particle):
		return

	list.append(particle)
