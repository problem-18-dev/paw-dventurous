@tool
@abstract
class_name Crate
extends StaticBody3D

## Emitted when the crate has been destroyed.
signal destroyed

@onready var _hurtbox: Hurtbox3D = $Hurtbox3D
@onready var _claim_component: ClaimComponent = $ClaimComponent


func _init() -> void:
	add_to_group(GroupConfig.CRATE)


func _ready() -> void:
	_hurtbox.hit_taken.connect(_on_hurtbox_hit_taken)


## Executes the on-hit logic for the [Crate], like jumping on top.
@abstract func hit() -> void


## Executs the on-attack logic for the [Crate], like when attacked.
@abstract func attack() -> void


## Returns [code]true[/code] if the player can bounce off.
func can_bounce_player() -> bool:
	return true


## Returns [code]true[/code] if the crate can be destroyed.
func can_be_destroyed() -> bool:
	return true


## Executes destruction and frees [Crate].
func _destroy() -> void:
	if not can_be_destroyed():
		return

	_claim_component.claim()
	destroyed.emit()
	queue_free()


func _on_hurtbox_hit_taken(_hitbox: Hitbox3D) -> void:
	attack()


func _on_claim_component_already_claimed() -> void:
	_destroy()
