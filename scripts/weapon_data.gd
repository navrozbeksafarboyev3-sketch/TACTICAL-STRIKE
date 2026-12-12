extends RefCounted
class_name WeaponData

const WEAPONS := {
	"AWP": {"damage": 100, "magazine": 5, "reserve": 30, "fire_rate": 1.2},
	"HK416": {"damage": 34, "magazine": 30, "reserve": 90, "fire_rate": 0.10},
	"AK-74": {"damage": 36, "magazine": 30, "reserve": 90, "fire_rate": 0.11},
	"M4A1": {"damage": 33, "magazine": 30, "reserve": 90, "fire_rate": 0.095},
	"SCAR-H": {"damage": 42, "magazine": 20, "reserve": 80, "fire_rate": 0.14},
	"MP5": {"damage": 25, "magazine": 30, "reserve": 120, "fire_rate": 0.075},
	"UMP45": {"damage": 30, "magazine": 25, "reserve": 100, "fire_rate": 0.12},
	"Desert Eagle": {"damage": 55, "magazine": 7, "reserve": 35, "fire_rate": 0.25}
}

static func get_weapon_names() -> Array:
	return WEAPONS.keys()

static func get_weapon(name: String) -> Dictionary:
	return WEAPONS.get(name, {})
