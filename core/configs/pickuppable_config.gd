class_name PickuppableConfig
extends Object

enum Type {
	DOG_TREAT,
	TENNIS_BALL,
	LIFE,
	MALPKA,
}

const HUSS_PICKUPPABLE_UID := "uid://buo66kidrscn5"

const PICKUPPABLE_DATA_UIDS := {
	Type.DOG_TREAT: "uid://cwu5imt73klx3",
	Type.TENNIS_BALL: "uid://cy0r34nqlorpw",
	Type.LIFE: "uid://beqgo12l8n0ma",
	Type.MALPKA: "uid://dk4pcqavl1xbf",
}


static func get_pickuppable_data(type: Type) -> PickuppableResource:
	return load(PICKUPPABLE_DATA_UIDS[type])
