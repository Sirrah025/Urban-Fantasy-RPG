class_name Attack
extends Object

var attacker_stat: int
var attack: int
var level: int 
var accuracy: int
var defense: int
var armor: int
var evasion: int
var crit_chance: int
var type: GlobalEnums.DamageType


func _init(attacker_power: int, 
	attack_power: int,
	attacker_level: int, 
	attacker_accuracy: int,
	target_defense: int, 
	target_armor: int, 
	target_evasion: int,
	critical_hit_chance: int,
	damage_type: GlobalEnums.DamageType
	):
		attacker_stat = attacker_power
		attack = attack_power
		level = attacker_level
		accuracy = attacker_accuracy
		defense = target_defense
		armor = target_armor
		evasion = target_evasion
		crit_chance = critical_hit_chance
		type = damage_type

func calc_damage() -> int:
	var attacker_damage = attacker_stat + attack
	var target_defense = defense + armor / 2
	var total_damage = attacker_damage - target_defense / 2
	return int(total_damage / 2 * randf_range(0.9, 1.1))

func try_hit() -> bool:
	return level + accuracy - evasion > randi_range(0,100)

func try_crit() -> bool:
	return level + crit_chance < randi_range(0,100)
