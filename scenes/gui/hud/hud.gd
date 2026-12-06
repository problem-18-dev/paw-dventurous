class_name HUD
extends Control

@onready var lives_label: Label = %LivesLabel
@onready var score_label: Label = %ScoreLabel


func _init() -> void:
	GameManager.lives_changed.connect(_on_lives_changed)
	GameManager.points_changed.connect(_on_points_changed)


func _on_lives_changed(lives: int) -> void:
	lives_label.text = "lives: %s" % lives


func _on_points_changed(points: int) -> void:
	score_label.text = "score: %s" % points
