class_name Player_Entity
extends Entity

# personal class
@export var Personal_Class: Class
var Personal_Class_Level: int
# active class
var Active_Class: Class
var Active_Class_Level: int

@export var Class_and_Level: Dictionary[Class, int] # Dictionary storing class and level in it.

var equipped_active_skills: Array[Skill]
var equipped_passive_skills: Array[Skill]
var total_active_skills: Array[Skill]
var total_passive_skills: Array[Skill]
