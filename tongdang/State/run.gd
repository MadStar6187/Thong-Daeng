extends PlayerState

@export var idle_state : PlayerState
@export var jump_state : PlayerState
@export var fall_state : PlayerState
@export var crouch_state : PlayerState

func process_physics(delta: float) -> PlayerState:
	parent.velocity.y += gravity * delta
	if parent.is_on_floor():
		if get_jump(): 
			return jump_state
	else:
		return fall_state
	if get_movement_input() == 0.0:
		return idle_state
	if get_crouch():
		return crouch_state

	var movement = get_movement_input() * move_speed

	if get_movement_input() < 0:
		animations.scale.x = -1
	elif get_movement_input() > 0:
		animations.scale.x = 1
	
	parent.velocity.x = movement
	parent.move_and_slide()
	return null
