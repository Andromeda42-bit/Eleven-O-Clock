extends Node2D
const obst = preload("res://scenes/obstacle.tscn")
const tomato = preload("res://scenes/tomato.tscn")
const garlic = preload("res://scenes/garlic.tscn")

var blood: int = 5
@onready var blood_bar = $UI/ProgressBar
@onready var blood_label = $UI/Label
@onready var timerobs = $obsttimer
@onready var scorelabel = $UI/Score
@onready var gameoverscreen = $UI/Control
@onready var finalscore = $UI/Control/Score
@onready var button = $UI/Control/Restart
@onready var mainmusic = $AudioStreamPlayer2D
var score: int = 0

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
	blood_label.text = "BLOOD:" + str(blood) + " out of 11"
	update_spwan_rate()
	mainmusic.pitch_scale = 1.0 + (float(blood)/11.0)*0.5


func inc_blood(amount: int):
	blood = min(blood + amount, 11)
	update_blood()

func decr_blood(amount: int):
	blood = max(blood - amount, 0)
	update_blood()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_blood()
	update_score()
	mainmusic.play()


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
		return 1.5
	elif blood <= 10:
		return 1.8
	elif blood <= 11:
		return 2.4

func get_jump_speed():
	if blood <= 2:
		return 0.7
	elif blood <= 10:
		return 1.0
	elif blood <= 11:
		return 2.0
		
func update_spwan_rate():
	if blood <= 2:
		timerobs.wait_time = 2.5
	elif blood <= 5:
		timerobs.wait_time = 2.0
	elif blood <= 8:
		timerobs.wait_time = 1.2
	elif blood <= 10:
		timerobs.wait_time = 1.1
	elif blood <= 11:
		timerobs.wait_time = 0.8

func update_score():
	scorelabel.text = "Score:" +str(score)

func add_score(amount: int):
	score = score + amount
	update_score()

func decr_score(amount: int):
	score = score - amount
	update_score()


func _on_scoredetector_area_entered(area: Area2D) -> void:
	if area.is_in_group("obstacles"): 
		add_score(5)

func game_over():
	get_tree().paused = true
	timerobs.stop()
	gameoverscreen.visible = true
	finalscore.text = "Final score:" + str(score)
	


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_back_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
