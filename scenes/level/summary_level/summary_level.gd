class_name SummaryLevel
extends Node3D

## Emitted when the summary has fully been shown to the player.
signal ready_to_continue


func finish() -> void:
	ready_to_continue.emit()
