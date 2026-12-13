extends Sprite2D
@export var scroll_speed: float = 18.0
@onready var bg2 = $"../movingbgfar2"
@onready var main = get_tree().current_scene
const bgwidth = 640.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x -= main.get_game_speed() * scroll_speed * delta
	bg2.position.x -= main.get_game_speed()*scroll_speed * delta
	if position.x <= -320:
		position.x = bg2.position.x + bgwidth
	if bg2.position.x <=-320: 
		bg2.position.x = position.x + bgwidth
