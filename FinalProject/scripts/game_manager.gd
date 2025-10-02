# CITATIONS:
# - dialogue: https://www.youtube.com/watch?v=Rd4bZEX2RCg, https://www.youtube.com/watch?v=Ydzj1bT_pC8

extends Node2D


var bad_response = 0
var holding_object:bool = false
var held_object

var stage = 1
const MAX_STAGE = 9

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("escape"):
		get_tree().quit()

func check_phone_number(input_num) -> bool:

	if input_num == "201-708-9097" and stage == 1:
		DialogueManager.show_dialogue_balloon(load("res://dialogue/margaret_collins.dialogue"), "layer_1")
	elif input_num == "506-441-0212" and stage == 3:
		DialogueManager.show_dialogue_balloon(load("res://dialogue/brian_jensen.dialogue"), "layer_1")
	elif input_num == "602-442-2388" and stage == 4:
		DialogueManager.show_dialogue_balloon(load("res://dialogue/dana_morales.dialogue"), "layer_1")
	elif input_num == "719-780-1244" and stage == 6:
		DialogueManager.show_dialogue_balloon(load("res://dialogue/priya_nair.dialogue"), "layer_1")
	elif input_num == "472-216-6497" and stage == 8:
		DialogueManager.show_dialogue_balloon(load("res://dialogue/elijah_brooks.dialogue"), "layer_1")
	else:
		return false
	return true

# Plays upon success acquiring personal information
func success():
	get_tree().change_scene_to_file("res://scenes/shared_screen/success_screen.tscn")
	
	
# Plays upon failure acquiring personal information
func fail():
	get_tree().change_scene_to_file("res://scenes/shared_screen/fail_screen.tscn")

	
	
func end_intro():
	get_tree().change_scene_to_file("res://scenes/goal_screen.tscn")
	
func end_fail_cutscene():
	get_tree().change_scene_to_file("res://scenes/end_screen/end_fail_screen.tscn")

func end_success_cutscene():
	get_tree().change_scene_to_file("res://scenes/end_screen/end_success_screen.tscn")
	
func get_ending():
	if MoneyBarValues.get_value() >= 100:
		end_success_cutscene()
	else:
		end_fail_cutscene()
		
func end_cutscene_end():
	get_tree().change_scene_to_file("res://scenes/end_screen/end_cutscene_end.tscn")
	
func final_quit():
	get_tree().change_scene_to_file("res://scenes/end_screen/final_quit.tscn")
	
