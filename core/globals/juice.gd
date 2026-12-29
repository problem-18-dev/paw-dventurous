## Any utility regarding game juice.
extends Node

## Emitted when the game's time scale been slowed down.
signal time_scale_changed(time_scale: float)

const SLOW_DOWN_DURATION := 0.05
const TIME_SCALE := 0.7


## Slows down the game's time scale for given [param duration] to [param time_scale].
## Emits [signal slowed_down].
func slow_down_async(duration = SLOW_DOWN_DURATION, time_scale := TIME_SCALE) -> void:
	Engine.time_scale = time_scale
	time_scale_changed.emit(time_scale)

	# Create timer that waits during pause, ignores engine time scale.
	await get_tree().create_timer(duration, false, false, true).timeout

	Engine.time_scale = 1
	time_scale_changed.emit(1)
