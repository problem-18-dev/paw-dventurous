class_name HUD
extends Control

const UID := "uid://c5krkfgodfymr"

@onready var _lives_label: Label = %LivesLabel
@onready var _score_label: Label = %ScoreLabel
@onready var _skip_panel: Panel = $SkipPanel


func _init() -> void:
	GameManager.lives_changed.connect(_on_lives_changed)
	GameManager.score_changed.connect(_on_score_changed)


## Sets the visiblity of the skip prompt.
func set_skip(value: bool) -> void:
	_skip_panel.visible = value


func _on_lives_changed(lives: int) -> void:
	_lives_label.text = "lives: %s" % maxi(0, lives)


func _on_score_changed(score: int) -> void:
	_score_label.text = "score: %s" % score
