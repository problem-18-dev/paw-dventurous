class_name PickuppableLotteryResource
extends Resource

## How long the lottery will take.
@export var duration := 2.0
## The display curve defines how long an item should display based on elapsed time.
@export var display_curve: Curve
## This lottery's entries.
@export var entries: Array[PickuppableLotteryEntryResource]
