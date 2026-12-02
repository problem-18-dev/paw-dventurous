@tool
@abstract
class_name Crate
extends StaticBody3D

@onready var _mesh: MeshInstance3D = $Mesh
@onready var _shape: CollisionShape3D = $Shape
@onready var _hurtbox: Hurtbox3D = $Hurtbox3D


func _init() -> void:
	add_to_group(GroupConfig.CRATE)


func _ready() -> void:
	_hurtbox.hit_taken.connect(_on_hurtbox_hit_taken, CONNECT_ONE_SHOT)


## Returns [code]true[/code] if the player can bounce off.
func can_bounce_player() -> bool:
	return true


## Executes the on-hit logic for the [Bounceable], like jumping on top.
@abstract func hit() -> void


## Executes destruction and frees [Bounceable], like when attacked.
@abstract func destroy() -> void


func _on_hurtbox_hit_taken(_hitbox: Hitbox3D) -> void:
	destroy()
