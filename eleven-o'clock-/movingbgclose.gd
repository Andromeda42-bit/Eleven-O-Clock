extends Sprite2D
@export var scroll_speed: float = 40.0
@onready var backround2 = $"../movingbgclose2"
@onready var main = get_tree().current_scene
const bgwidth = 640.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x -= scroll_speed * main.get_game_speed()* delta
	backround2.position.x -= scroll_speed * main.get_game_speed() * delta
	if position.x <= -320:
		position.x = backround2.position.x + bgwidth
	if backround2.position.x <=-320:
		backround2.position.x = position.x + bgwidth
