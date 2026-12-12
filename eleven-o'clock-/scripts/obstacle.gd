extends Area2D
@onready var main = get_tree().current_scene
var speed = 518.0

func _process(delta):
	position.x -= main.get_game_speed() * speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		main.game_over()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
