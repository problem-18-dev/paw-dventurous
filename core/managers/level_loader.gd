## The game's [Level] loader.
class_name LevelLoader
extends Node

## Emitted when the level has fully loaded.
signal level_loaded(level: Level)
## Emitted when the level load has failed.
signal level_load_failed

@export var game: Game
## The root under which to put and remove the level.
@export var level_root: Node3D
@export_group("Loading")
## Loading screen to show.
@export var loading_screen_scene: PackedScene
## [Control] under which to add the [LoadingScreen].
@export var loading_root: Control

var current_level_id: LevelConfig.Level
var current_level: Level

var _progress: Array[float] = []
var _next_level_path: String
var _next_level_id: LevelConfig.Level
var _use_sub_threads := true
var _loading_screen: LoadingScreen


func _ready() -> void:
	set_process(false)


func _process(_delta: float) -> void:
	var load_status := ResourceLoader.load_threaded_get_status(_next_level_path, _progress)
	_loading_screen.set_progress(_progress[0])

	match load_status:
		ResourceLoader.THREAD_LOAD_INVALID_RESOURCE, ResourceLoader.THREAD_LOAD_FAILED:
			Log.err(error_string(load_status))
			set_process(false)
			await _loading_screen.finish_and_queue_free()
			_loading_screen = null
			level_load_failed.emit()
		ResourceLoader.THREAD_LOAD_LOADED:
			set_process(false)
			current_level = ResourceLoader.load_threaded_get(_next_level_path).instantiate()
			current_level_id = _next_level_id

			await _loading_screen.finish_and_queue_free()
			_loading_screen = null

			level_root.add_child(current_level)
			level_loaded.emit(current_level)


## Lets current frame finish, and prepares the loading screen. Make sure to await.
func prepare_loading() -> void:
	await get_tree().process_frame

	_loading_screen = loading_screen_scene.instantiate()
	loading_root.add_child(_loading_screen)
	await _loading_screen.screen_ready


## Start loading the level. Throws error with invalid level.
func load_level(level: LevelConfig.Level) -> void:
	await unload_level()

	_next_level_path = LevelConfig.get_level_uid(level)
	_next_level_id = level

	var state := ResourceLoader.load_threaded_request(_next_level_path, "", _use_sub_threads)
	assert(state == OK, "[Scene loader]: Error occurred when requesting scene. Error: %s" % state)

	set_process(true)


## Unloads the currently loaded level and lets current frame finish. Make sure to await.
func unload_level() -> void:
	if not is_instance_valid(current_level):
		return

	current_level.queue_free()
	current_level = null
	await get_tree().process_frame


## Unloads current level, prepares loading, and loads current level again.
func reload() -> void:
	await prepare_loading()
	await load_level(current_level_id)
