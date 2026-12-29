@tool
class_name DebrisParticles
extends CPUParticles3D

@export_tool_button("Play") var play_action: Callable = play


func play() -> void:
	restart()


## Stops emitting without emitting [signal finished].
func stop() -> void:
	emitting = false
