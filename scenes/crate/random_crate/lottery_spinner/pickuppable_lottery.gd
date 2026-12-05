@tool
class_name PickuppableLottery
extends Node3D

## Emitted when the roll has finished.
signal roll_finished(result: PickuppableLotteryEntryResource)

@export var data: PickuppableLotteryResource


func _get_configuration_warnings() -> PackedStringArray:
	var errors: PackedStringArray = []
	if get_children().is_empty():
		errors.append("At least one Sprite3D must be child of PickuppableLottery.")
	if not data:
		errors.append("No data given.")
	elif data.entries.is_empty():
		errors.append("Data entries are empty.")
	return errors


## Rolls the lottery, decides result and displays randomized entries.
## Emits [signal roll_finished] with result when done.
func roll() -> void:
	if not data or data.entries.is_empty():
		Log.err("Trying to spin without resource given.")
		return

	var elapsed := 0.0
	var result := _decide_result()

	while elapsed < data.duration:
		# Need to start at more than zero, otherwise infinite loop.
		var sample := maxf(elapsed / data.duration, 0.01)
		var time := data.display_curve.sample(sample)

		var show_result := elapsed + time >= data.duration
		var entry: PickuppableLotteryEntryResource = (
			result
			if show_result
			else data \
					.entries \
					.pick_random()
		)
		_display(entry.texture)

		await get_tree().create_timer(time, false).timeout
		elapsed += time

	_finish(result)


func _decide_result() -> PickuppableLotteryEntryResource:
	var total := 0.0
	for entry in data.entries:
		total += maxf(entry.chance, 0)

	var random := randf() * total
	for entry in data.entries:
		random -= maxf(entry.chance, 0)

		if random <= 0:
			return entry

	return data.entries.back()


func _finish(entry: PickuppableLotteryEntryResource) -> void:
	_display(entry.texture)
	roll_finished.emit(entry)


## TODO: FIX THIS, ITS TEMPORARY SHIT
func _display(texture: Texture) -> void:
	for sprite: Sprite3D in get_children():
		sprite.pixel_size = 0.015
		sprite.texture = texture
