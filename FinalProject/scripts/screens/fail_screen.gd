extends Node2D

func _ready() -> void:
	MoneyBarValues.visible(true)
	
func _on_next_contact_pressed() -> void:
	GameManager.stage += 1
	if (GameManager.stage < GameManager.MAX_STAGE):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/end_screen/end_cutscene_start.tscn")
