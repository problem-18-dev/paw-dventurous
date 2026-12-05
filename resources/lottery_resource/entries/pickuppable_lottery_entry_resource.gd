class_name PickuppableLotteryEntryResource
extends Resource

@export var type: PickuppableConfig.Type
@export var texture: Texture
@export var count: int
## Number between 0.0 and 1.0, determines the odds of this entry being dropped,
@export_range(0, 1) var chance: float
