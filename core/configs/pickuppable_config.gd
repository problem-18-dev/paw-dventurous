class_name PickuppableConfig
extends Object

enum Type {
	DOG_TREAT,
	TENNIS_BALL,
	LIFE,
}

const BASE_PICKUPPABLE_UID := "uid://3crdtviaomrl"
const HUSS_PICKUPPABLE_UID := "uid://buo66kidrscn5"

const PICKUPPABLE_UIDS := {
	Type.DOG_TREAT: "uid://cwu5imt73klx3",
	Type.TENNIS_BALL: "uid://cy0r34nqlorpw",
	Type.LIFE: "uid://beqgo12l8n0ma",
}


static func get_pickuppable_data(type: Type) -> PickuppableResource:
	return load(PICKUPPABLE_UIDS[type])
