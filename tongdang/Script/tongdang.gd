class_name Player
extends CharacterBody2D

@onready var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
@onready var label : Label = $Label
@onready var statemachine : Node = $PlayerStateMachine
@onready var anima : AnimatedSprite2D = $anima
@onready var animafx : AnimationPlayer = $anima_fx

@export var die : bool = false

func _ready() -> void:
	statemachine.init(self, anima)

func _unhandled_input(event : InputEvent) -> void:
	statemachine.process_input(event)

func _physics_process(delta : float) -> void:
	statemachine.process_physics(delta)
	
func _process(delta : float) -> void:
	statemachine.process_frame(delta)

func tongdang_die():
	die = true
	anima.play("Die")
	animafx.play("Die")
	set_physics_process(false)
	set_process(false)
	set_process_unhandled_input(false)

func _on_hurtbox_area_entered(area):
	if area.name == "hitbox_component":
		tongdang_die()

func _on_anima_fx_animation_finished(anim_name):
	queue_free()
