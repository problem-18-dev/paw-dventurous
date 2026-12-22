class_name HUD
extends Control

const UID := "uid://c5krkfgodfymr"

@onready var lives_label: Label = %LivesLabel
@onready var score_label: Label = %ScoreLabel


func _init() -> void:
	GameManager.lives_changed.connect(_on_lives_changed)
	GameManager.score_changed.connect(_on_score_changed)


func _on_lives_changed(lives: int) -> void:
	lives_label.text = "lives: %s" % lives


func _on_score_changed(score: int) -> void:
	score_label.text = "score: %s" % score
