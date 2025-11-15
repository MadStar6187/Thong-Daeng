extends PlayerState

@export var idle_state : PlayerState
@export var run_state : PlayerState
@export var jump_state : PlayerState
@export var crouch_state : PlayerState
@export var hit_state : PlayerState

func enter() -> void:
	super()
	animations.offset.y = -29.0
	parent.velocity.y *= 1.0
	parent.velocity.y = 0

func process_physics(delta: float) -> PlayerState:
	parent.velocity.y += gravity * delta

	var movement = get_movement_input() * move_speed
	
	if get_movement_input() < 0:
		animations.scale.x = -1
	elif get_movement_input() > 0:
		animations.scale.x = 1
	parent.velocity.x = movement
	parent.move_and_slide()
	
	if parent.is_on_floor():
		if movement != 0:
			animations.offset.y = -32.0
			return run_state
		return idle_state
	return null
