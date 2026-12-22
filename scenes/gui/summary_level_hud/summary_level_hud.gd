class_name LevelSummaryHUD
extends Control

const UID := "uid://dlmvgg0cw8ptb"

@onready var label: Label = $MarginContainer/VBoxContainer/Label
@onready var continue_label: Label = $MarginContainer/VBoxContainer/ContinueLabel


func set_crate_data(total_crates: int, destroyed_crates: int) -> void:
	label.text = "You got %s/%s crates!" % [destroyed_crates, total_crates]
