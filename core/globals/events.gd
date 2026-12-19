extends Node

var particles := Particles.new()

class Particles:
	signal particle_requested(type: ParticlesManager.Type, at: Vector3)
