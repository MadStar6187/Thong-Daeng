extends PlayerState

@export var idle_state : PlayerState
@export var run_state : PlayerState
@export var jump_state : PlayerState
@export var fall_state : PlayerState

func enter() -> void:
	super()
	animations.offset.y = -32.0
	parent.velocity.x = 0
	
func process_input(_event: InputEvent) -> PlayerState:
	return null

func process_physics(delta: float) -> PlayerState:
	animations.scale.y = 0.5
	parent.velocity.y += gravity * delta
	parent.move_and_slide()
	
	if parent.is_on_floor() and get_jump():
		animations.scale.y = 1.0
		return jump_state
	elif get_crouch() == false:
		if get_movement_input():
			animations.scale.y = 1.0
			return run_state
		else:
			animations.scale.y = 1.0
			return idle_state

	if get_movement_input() < 0:
		animations.scale.x = -1
	elif get_movement_input() > 0:
		animations.scale.x = 1

	if !parent.is_on_floor():
		return fall_state

	return null
