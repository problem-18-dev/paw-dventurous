class_name LevelConfig
extends Object

enum Level {
	LEVEL_ONE,
	TEST_LEVEL,
	TEST_CHECKPOINT,
	TEST_CRATE,
}

enum TestLevel {
	
}

const LEVEL_UIDS := {
	Level.TEST_LEVEL: "uid://cp00sg7wweix1",
	Level.TEST_CHECKPOINT: "uid://dj7hqmug3h7aa",
	Level.TEST_CRATE: "uid://bs3qwie0qnt7y",
	Level.LEVEL_ONE: "uid://cmkx1iadkv0aw",
}


## Returns UID for [param level].
static func get_level_uid(level: Level) -> String:
	return LEVEL_UIDS[level]


## Returns instantiated [param level].
static func get_packed_level(level: Level) -> PackedScene:
	return load(LEVEL_UIDS[level])
