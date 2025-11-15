extends PlayerState

@export var idle_state: PlayerState
@export var run_state: PlayerState
@export var fall_state: PlayerState
@export var crouch_state: PlayerState

func enter() -> void:
	super()
	animations.offset.y = -29.0
	parent.velocity.y = -jump_power

func process_physics(delta: float) -> PlayerState:
	parent.velocity.y += gravity * delta

	if parent.velocity.y > 0:
		return fall_state
	if get_jump_cut():
		parent.velocity.y *= 0.5

	var movement = get_movement_input() * move_speed

	if movement != 0:
		if get_movement_input() < 0:
			animations.scale.x = -1
		elif get_movement_input() > 0:
			animations.scale.x = 1
	parent.velocity.x = movement
	parent.move_and_slide()

	if parent.is_on_floor():
		if movement != 0:
			return run_state
		return idle_state
	return null
