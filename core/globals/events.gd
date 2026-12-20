extends Node

var particles := Particles.new()


class Particles:
	## Emitted when a particle was requested at a given global position.
	signal particle_requested(type: ParticlesManager.Type, at: Vector3)
