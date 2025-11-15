extends Area2D

var player : Player
@export var next_level : int

func _ready():
	player = get_tree().get_first_node_in_group("Player")

func _on_body_entered(body):
	var lvl_path = "res://Level/level_" + str(next_level) + ".tscn"
	print(lvl_path)
	#if body == player:
		#print("res://Level/level_" + str(next_level) + ".tscn")
	get_tree().change_scene_to_file("res://Level/level_" + str(next_level) + ".tscn")
	
	#var nxt_lvl = lvl_path.insta
 	#get_tree().change_scene_to_packed()
