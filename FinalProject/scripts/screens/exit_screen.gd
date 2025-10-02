extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MoneyBarValues.visible(false)
	
func _on_yes_pressed() -> void:
	get_tree().quit()


func _on_no_pressed() -> void:
	MoneyBarValues.visible(true)
	get_tree().change_scene_to_file("res://scenes/game.tscn")
