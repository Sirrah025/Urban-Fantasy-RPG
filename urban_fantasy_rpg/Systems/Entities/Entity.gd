class_name Entity
extends Resource

@export var Max_HP: int
@export var Max_MP: int
@export var Strength: int
@export var Intelligence: int
@export var Restoration: int
@export var Vitality: int
@export var Speed: int
@export var Evasion: int
var armor: int

var hp: int:
	set(value):
		hp = clampi(value, 0, Max_HP)
	get:
		return hp

var mp: int:
	set(value):
		mp = clampi(value, 0, Max_MP)
	get:
		return mp
