extends Control

@export var turn_bar: PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	turn_ends()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func set_entity_turns(entities: Array) -> void:
	for entity in entities:
		add_child(null)
		#TODO: Set has_advantage in relevant children
		
	var entity_index := 0
	for child in get_children():
		#TODO: connect signals to bars
		entity_index += 1
		child.entity_turn_starts.connect(turn_starts)
		child.start_counter()


func turn_starts() -> void:
	for child in get_children():
		child.stop_counter()

func turn_ends() -> void:
	for child in get_children():
		child.start_counter()
