class_name LevelConfig
extends Object

enum Level {
	LEVEL_ONE,
	LEVEL_TWO,
	LEVEL_THREE,
	LEVEL_FOUR,
	LEVEL_FIVE,
	LEVEL_SUMMARY,
	TEST_LEVEL,
	TEST_CHECKPOINT,
	TEST_CRATE,
}

const LEVEL_UIDS := {
	Level.TEST_LEVEL: "uid://cp00sg7wweix1",
	Level.TEST_CHECKPOINT: "uid://dj7hqmug3h7aa",
	Level.TEST_CRATE: "uid://bs3qwie0qnt7y",
	Level.LEVEL_ONE: "uid://cmkx1iadkv0aw",
	Level.LEVEL_TWO: "uid://bn4as54incilb",
	Level.LEVEL_THREE: "uid://j3lr6kj2qpgt",
	Level.LEVEL_FOUR: "uid://bwdeli88an0di",
	Level.LEVEL_FIVE: "uid://b0mvjcqjvkvxq",
	Level.LEVEL_SUMMARY: "uid://bbosawxjvbqhg",
}

## Name of the level's root node. Important for persistence.
const LEVEL_STRINGS: Dictionary[LevelConfig.Level, StringName] = {
	Level.LEVEL_ONE: &"LevelOne",
	Level.LEVEL_TWO: &"LevelTwo",
	Level.LEVEL_THREE: &"LevelThree",
	Level.LEVEL_FOUR: &"LevelFour",
	Level.LEVEL_FIVE: &"LevelFive",
}


## Returns UID for [param level].
static func get_level_uid(level: LevelConfig.Level) -> String:
	return LEVEL_UIDS[level]


## Returns instantiated [param level].
static func get_packed_level(level: LevelConfig.Level) -> PackedScene:
	return load(LEVEL_UIDS[level])
