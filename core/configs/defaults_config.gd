## Configuration for game defaults.
class_name DefaultsConfig
extends Object

# Level
const DEFAULT_LEVEL := LevelConfig.Level.LEVEL_ONE

# Player
const DEFAULT_LIVES := 3
const DEFAULT_SCORE := 0
const DEFAULT_MALPKA := false

# Claims
const DEFAULT_CLAIMED_CRATES: Array = []
const DEFAULT_CLAIMED_PICKUPPABLES: Array = []
const DEFAULT_CLAIMED_SPECIALS: Array = []

# Checkpoint
const DEFAULT_CHECKPOINT_PATH := NodePath("")
const DEFAULT_CHECKPOINT_POSITION := Vector3.ZERO
