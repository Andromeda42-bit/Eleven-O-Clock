extends CharacterBody2D
@onready var main = get_tree().current_scene

var SPEED = 400.0
var JUMP_VELOCITY = -450.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta *main.get_jump_speed()

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY * main.get_jump_speed()

	move_and_slide()
