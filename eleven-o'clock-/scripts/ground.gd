extends StaticBody2D
@export var scroll_speed: float = 40.0
@onready var ground1 = $Sprite2D
@onready var ground2 = $Sprite2D2
@onready var main = get_tree().current_scene
const bgwidth = 640.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var movement = scroll_speed * main.get_game_speed() * delta
	ground1.position.x -= movement
	ground2.position.x -= movement
	
	if ground1.position.x <= -320:
		ground1.position.x = ground2.position.x + bgwidth
	if ground2.position.x <=-320:
		ground2.position.x = ground1.position.x + bgwidth
