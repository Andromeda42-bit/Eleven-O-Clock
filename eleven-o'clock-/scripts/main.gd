extends Node2D

var blood: int = 5
@onready var blood_bar = $UI/ProgressBar
@onready var blood_label = $UI/Label

func update_blood():
	blood_bar.value = blood
	blood_label.text = "BLOOD:" + str(blood) + "/11"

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
