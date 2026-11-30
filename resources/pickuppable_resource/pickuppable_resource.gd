## Responsible for all data regarding pickuppable items.
class_name PickuppableResource
extends Resource

@export var type: GameConfig.PickuppableType
## Name to be used for scene instantiation.
@export var name := &"Pickuppable"
## Model that will be used for the item.
@export var model: PackedScene
