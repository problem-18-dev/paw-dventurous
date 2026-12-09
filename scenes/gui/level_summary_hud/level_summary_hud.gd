class_name LevelSummaryHUD
extends Control

@onready var label: Label = $MarginContainer/Label


func set_crate_data(total_crates: int, destroyed_crates: int) -> void:
	label.text = "You got %s/%s crates!" % [destroyed_crates, total_crates]
