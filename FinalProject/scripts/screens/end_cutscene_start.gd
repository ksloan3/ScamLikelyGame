extends Node2D



func _ready() -> void:
	Music.stop()

func _on_button_pressed() -> void:
	GameManager.get_ending()
