@tool
class_name DebrisParticles
extends CPUParticles3D


@export_tool_button("Play") var play_action: Callable = play


func play() -> void:
	emitting = true
