extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MoneyBarValues.visible(false)
	DialogueManager.show_cutscene_balloon(load("res://dialogue/intro_cutscene.dialogue"), "start")


# Called every frame. 'delta' is the elapsed time since the previous frame.

	
func _on_tree_exiting() -> void:
	MoneyBarValues.visible(true)
