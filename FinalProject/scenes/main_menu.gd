extends Node2D


func _ready() -> void:
	MoneyBarValues.visible(false)

func _on_play_button_pressed() -> void:
	MoneyBarValues.visible(true)
	get_tree().change_scene_to_file("res://scenes/intro.tscn")
	



func _on_exit_3_pressed() -> void:
	$Control3.visible = false


func _on_exit_2_pressed() -> void:
	$Control2.visible = false


func _on_exit_1_pressed() -> void:
	$Control.visible = false
