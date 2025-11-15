extends PlayerState

@export var run_state : PlayerState
@export var jump_state : PlayerState
@export var crouch_state : PlayerState
@export var fall_state : PlayerState

func enter() -> void:
	super()
	animations.offset.y = -32.0
	parent.velocity.x = 0

func process_input(_event: InputEvent) -> PlayerState:

	if get_jump() and parent.is_on_floor():
		return jump_state
	if get_movement_input() != 0.0:
		return run_state
	if get_crouch():
		return crouch_state
	
	return null
	
func process_physics(delta: float) -> PlayerState:
	parent.velocity.y += gravity * delta
	parent.move_and_slide()

	if !parent.is_on_floor():
		return fall_state
	return null
