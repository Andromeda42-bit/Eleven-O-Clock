extends Area2D
@onready var main = get_tree().current_scene

var speed = 700.0

func _process(delta):
	position.x -= main.get_game_speed() * speed * delta


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		main.decr_blood(1)
		main.decr_score(1)
		queue_free()
