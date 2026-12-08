class_name LevelSummaryHUD
extends Control

@onready var label: Label = $MarginContainer/Label


func set_crates_count(count: int) -> void:
	label.text = "You got %s crates!" % count
