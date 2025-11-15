extends PlayerState

func enter() -> void:
	super()

func process_physics(delta: float) -> PlayerState:
	
	if get_movement_input() < 0:
		animations.scale.x = -1
	elif get_movement_input() > 0:
		animations.scale.x = 1

	parent.move_and_slide()
	
	if parent.is_on_floor():
		if get_movement_input() != 0:
			animations.offset.y = -32.0
	return null
