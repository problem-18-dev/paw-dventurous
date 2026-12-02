class_name PickuppableConfig
extends Object

enum Type {
	DOG_TREAT,
	TENNIS_BALL,
	LIFE,
}

const SCENE_UID := "uid://w3m1dk4pk1lm"

const PICKUPPABLE_UIDS := {
	Type.DOG_TREAT: "uid://cwu5imt73klx3",
	Type.TENNIS_BALL: "uid://cy0r34nqlorpw",
	Type.LIFE: "uid://beqgo12l8n0ma",
}


static func get_pickuppable_data(type: Type) -> PickuppableResource:
	return load(PICKUPPABLE_UIDS[type])
