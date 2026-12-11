extends Node2D
const obst = preload("res://scenes/obstacle.tscn")
const tomato = preload("res://scenes/tomato.tscn")
const garlic = preload("res://scenes/garlic.tscn")

var blood: int = 5
@onready var blood_bar = $UI/ProgressBar
@onready var blood_label = $UI/Label
@onready var timerobs = $obsttimer


func spawn_obj():
	var chance = randi_range(1, 100)
	var new_obj
	
	if chance <= 50:
		new_obj = obst.instantiate()
	elif chance <= 80:
		new_obj = tomato.instantiate()
	else:
		new_obj = garlic.instantiate()
	add_child(new_obj)
	new_obj.position = Vector2 (680, 250)


func update_blood():
	blood_bar.value = blood
	blood_label.text = "BLOOD:" + str(blood) + "/11"
	update_spwan_rate()

func inc_blood(amount: int):
	blood = min(blood + amount, 11)
	update_blood()

func decr_blood(amount: int):
	blood = max(blood - amount, 0)
	update_blood()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_blood()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_obsttimer_timeout() -> void:
	spawn_obj()

func get_game_speed():
	if blood <= 2:
		return 0.7
	elif blood  <= 5:
		return 1.0
	elif blood <= 8:
		return 1.2
	elif blood <= 10:
		return 1.4
	elif blood <= 11:
		return 1.6

func update_spwan_rate():
	if blood <= 2:
		timerobs.wait_time = 2.5
	elif blood <= 5:
		timerobs.wait_time = 2.0
	elif blood <= 8:
		timerobs.wait_time = 1.6
	elif blood <= 10:
		timerobs.wait_time = 1.3
	elif blood <= 11:
		timerobs.wait_time = 1.0
