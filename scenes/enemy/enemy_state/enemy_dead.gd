class_name EnemyDead
extends EnemyState


func enter(data := { }) -> void:
	var hitbox: Hitbox3D = data.get("hitbox")

	if not hitbox:
		Log.err("Enemy hurt without hitbox given. Letting enemy turn.")
		finished.emit(EnemyTurn)
		return

	Juice.slow_down_async()
	_huss(hitbox)


func _physics_update(_delta: float) -> void:
	enemy.move_and_slide()


func _huss(hitbox: Hitbox3D) -> void:
	enemy.is_hussed = true
	enemy.shape.set_deferred(&"disabled", true)
	enemy.hitbox.disable()
	enemy.hurtbox.is_invincible = true

	var from := hitbox.global_position
	enemy.huss_component.huss(from)
