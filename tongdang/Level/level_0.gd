class_name Level
extends Node2D

@onready var bombs = preload("res://Scene/bomb.tscn")

func _process(_delta):
	
	if Input.is_action_just_pressed("left_mouse"):
		var bomb = bombs.instantiate()
		bomb.position = get_global_mouse_position()
		add_child(bomb)
