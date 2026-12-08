extends Area2D
@onready var main = get_tree().current_scene

var speed = 300.0

func _process(delta):
	position.x -= speed * delta


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		main.decr_blood(1)
		queue_free()
