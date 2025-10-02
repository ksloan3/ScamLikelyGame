extends Node2D

@onready var good_choice: Button = $ColorRect/goodChoice
@onready var bad_choice_1: Button = $ColorRect/badChoice1
@onready var bad_choice_2: Button = $ColorRect/badChoice2
@onready var email_dialogue_screen: Node2D = $"."

@export var returnText : String = " HII "
signal choice_made(choice_text: String)
var email_scene_resource = preload("res://Emailthings/scenes/email_screen.tscn")
var email_instance: Node = null
	# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if email_scene_resource == null:
		print("Email  scene failed to preload!")
	email_instance = email_scene_resource.instantiate()
	add_child(email_instance)
	# Called every frame. 'delta' is the elapsed time since the previous frame.
	pass
	
func modify_button_text(texts:Dictionary, part_number:int) -> void:
	visible = true

	var options: Array[String] = [
	texts[part_number]["good"],
	texts[part_number]["bad"][0],
	texts[part_number]["bad"][1]
	]
	options.shuffle()

	good_choice.text = options[0]
	bad_choice_1.text = options[1]
	bad_choice_2.text = options[2]

func _on_good_choice_pressed() -> void:

	returnText = good_choice.text
	emit_signal("choice_made", returnText)
	email_dialogue_screen.visible = false

func _on_bad_choice_1_pressed() -> void:
	returnText = bad_choice_1.text
	emit_signal("choice_made", returnText)
	email_dialogue_screen.visible = false


func _on_bad_choice_2_pressed() -> void:
	returnText = bad_choice_2.text
	emit_signal("choice_made", returnText)
	email_dialogue_screen.visible = false		
		
		
