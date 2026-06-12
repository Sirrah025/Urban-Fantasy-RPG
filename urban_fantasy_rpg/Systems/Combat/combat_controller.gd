extends Node

signal turn_over

var entities: Array

@onready var turn_bars = %"Turn Bars"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func set_up_combat() -> void:
	# TODO: add entities as children in the scene, add nodes to an array of nodes
	turn_bars.set_entity_turns(entities)
