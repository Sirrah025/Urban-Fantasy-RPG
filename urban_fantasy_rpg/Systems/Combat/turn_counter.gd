extends ProgressBar

signal entity_turn_starts

var speed := 5 # set by speed stat by the character
var speed_differential := 1 # normalizing speed so value doesn't go too fast

var incrementing = false
var has_advantage = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if has_advantage:
		value = max_value/2


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if value == max_value:
		stop_counter()
		value = 0
		entity_turn_starts.emit()
	if incrementing:
		value += delta * (speed / speed_differential)

func weakness_hit() -> void:
	value -= max_value/4

func stop_counter() -> void:
	incrementing = false
	

func start_counter() -> void:
	incrementing = true
