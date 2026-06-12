extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

var activated = false
var move_range := 30
var movement_range_origin: Vector3


func _ready() -> void:
	_set_movement_range_origin()


func _set_movement_range_origin() -> void:
	movement_range_origin = global_position


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if !activated:
		return
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	move_and_slide()
	position.x = clamp(position.x, movement_range_origin.x-move_range, movement_range_origin.x+move_range)
	position.z = clamp(position.z, movement_range_origin.z-move_range, movement_range_origin.z+move_range)


func entity_turn_starts() -> void:
	activated = true
