# Configuration for the [GamePersistenceManager].
class_name PersistenceConfig
extends Object

## Path of the persistence file. Only relevant if cookies enabled.
const PERSISTENCE_FILE_PATH := &"user://game_persistence.cfg"

# Level
const LEVEL_SECTION := &"level"
const LEVEL_KEY := &"level"


# Claims
const CLAIMS_SECTION := &"claims"
const CLAIMS_CRATES_KEY := &"crates"
const CLAIMS_PICKUPPABLES_KEY := &"pickuppables"
const CLAIMS_SPECIALS_KEY := &"specials"

# Checkpoint
const CHECKPOINT_SECTION := &"checkpoint"
const CHECKPOINT_POSITION_KEY := &"checkpoint_position"
const CHECKPOINT_PATH_KEY := &"checkpoint_path"
const MALPKA_KEY := &"malpka"

# Player
const PLAYER_SECTION := &"player"
const LIVES_KEY := &"lives"
const SCORE_KEY := &"score"
