extends Camera2D

@export var player : CharacterBody2D
var y_fixed := 0.0
var vihok = 2.0
var vihok2 = -120
func _ready():
	if player:
		y_fixed = player.global_position.y + position.y
	set_process(true)

func _process(delta):
	if player:
		global_position.x = player.global_position.x
		#global_position.y = position.y

func _physics_process(delta):
	
	if player:
		if player.die:
			focus_to_tongdang(delta)
	
func focus_to_tongdang(delta):
	if zoom != Vector2(4, 4):
		vihok += delta * 3.5
		vihok2 += delta * 150
		zoom.x = clamp(vihok, 2, 4)
		zoom.y = clamp(vihok, 2, 4)
		offset.y = clamp(vihok2, -120, -40)
		print(offset.y)
