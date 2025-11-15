class_name PlayerState
extends Node

@export var animation_name : String
@export var move_speed : int = 300
@export var jump_power : int = 350
@export var label : Label
@onready var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var parent : CharacterBody2D
var animations : AnimatedSprite2D

func enter() -> void:
	animations.play(animation_name)
	label.text = str(animation_name)

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> PlayerState:
	return null

func process_frame(_delta: float) -> PlayerState:
	return null

func process_physics(_delta: float) -> PlayerState:
	return null

func get_movement_input() -> float:
	return Input.get_axis("move_left", "move_right")

func get_jump() -> bool:
	return Input.is_action_just_pressed("jump")

func get_jump_cut() -> bool:
	return Input.is_action_just_released("jump")

func get_attack() -> bool:
	return Input.is_action_just_released("E")

func get_crouch() -> bool:
	return Input.is_action_pressed("move_down")
