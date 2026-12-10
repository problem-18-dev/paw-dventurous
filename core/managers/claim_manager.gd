class_name ClaimManager
extends Node

var _claimed: Dictionary[ClaimConfig.Category, ClaimList]


## Claims and adds to claim list.
func claim(id: NodePath, category: ClaimConfig.Category) -> void:
	var claim_list: ClaimList = _claimed.get_or_add(category, ClaimList.new())
	claim_list.add_claim(id)


## Returns all claimed data.
func get_claimed() -> Dictionary[ClaimConfig.Category, ClaimList]:
	return _claimed


func set_category_claims(claims: Array[NodePath], category: ClaimConfig.Category) -> void:
	for node_path in claims:
		claim(node_path, category)


func clear() -> void:
	_claimed = { }


class ClaimList:
	var claims: Array[NodePath]


	func add_claim(new_claim: NodePath) -> void:
		if claims.has(new_claim):
			return

		claims.append(new_claim)
