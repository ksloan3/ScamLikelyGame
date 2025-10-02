extends Node2D

@onready var add_money = $Node2D/AddMoney/AnimationPlayer
@onready var timer: Timer = $Timer
@onready var button: Button = $Node/Button
@onready var next_contact: Button = $Node/NextContact

func _ready() -> void:
	next_contact.visible = false
	next_contact.disabled = true
	MoneyBarValues.visible(true)
	
	
func _on_button_pressed() -> void:
	GameManager.stage += 1
	add_money.play("pop_up")
	button.disabled = true
	next_contact.disabled = false
	next_contact.visible = true
	MoneyBarValues.increase_val(12.5)
	

func _on_next_contact_pressed() -> void:
	if (GameManager.stage < GameManager.MAX_STAGE):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/end_screen/end_cutscene_start.tscn")
