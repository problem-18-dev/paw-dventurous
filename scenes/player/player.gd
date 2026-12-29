class_name Player
extends CharacterBody3D

## Emitted when the player has died from any cause.
signal died
## Emitted when the player has finished when calling [method finish_at].
signal finished

const UID := "uid://coj7g664wteod"

var reversed_movement := false

@onready var fsm: StateMachine = $StateMachine
@onready var shape: CollisionShape3D = $Shape
@onready var model: PlayerModel = $Model
@onready var hurtbox: Hurtbox3D = $Hurtbox3D
@onready var hitbox: Hitbox3D = $Hitbox3D
@onready var attack_module: PlayerAttackModule = %AttackModule
@onready var invincibility_module: PlayerInvinciblityModule = %InvincibilityModule
@onready var malpka_module: PlayerMalpkaModule = %MalpkaModule
@onready var flicker: Flicker = %FlickerModule
@onready var turn_toward: TurnToward3D = %TurnToward
@onready var jump_input_buffer: InputBuffer = $JumpInputBuffer
@onready var noise_emitter: PhantomCameraNoiseEmitter3D = $NoiseEmitter3D


## Deferred creation and spawn of [Player] at given global position.
## If [param reverse_movement] is [code]true[/code], forward and backwards axis are reversed.
static func spawn(at: Vector3) -> Player:
	var instance: Player = load(UID).instantiate()

	var tree: SceneTree = Engine.get_main_loop()
	var container: Node3D = tree.get_first_node_in_group(&"entities")

	instance.position = container.to_local(at)
	container.add_child.call_deferred(instance)
	return instance


func _init() -> void:
	add_to_group(GroupConfig.PLAYER)


func _ready() -> void:
	fsm.change_state(PlayerAirFall)


## Makes player walk towards a certain destination, and enter finish state.
## Emits [signal finished].
func finish_at(destination: Vector3) -> void:
	fsm.change_state(PlayerFinish, { "destination": destination })


## Makes player die from falling.
func fall() -> void:
	fsm.change_state(PlayerDead, { "cause": PlayerDead.Cause.FALL })


## Disables all input and movement of the player.
func disable_input_and_movement() -> void:
	model.stop()
	hurtbox.is_invincible = true
	hitbox.disable()
	attack_module.disable()
	flicker.disable()


## Activates malpka protection.
func activate_malpka() -> void:
	malpka_module.activate()


func reverse_movement() -> void:
	reversed_movement = true


func _on_player_attack_module_attack_requested() -> void:
	model.attack()
	hitbox.enable()


func _on_attack_module_finished() -> void:
	hitbox.disable()


func _on_hurtbox_3d_hit_taken(hitbox_taken: Hitbox3D) -> void:
	fsm.change_state(PlayerHurt, { "hitbox": hitbox_taken })


func _on_invincibility_module_finished() -> void:
	flicker.disable()
