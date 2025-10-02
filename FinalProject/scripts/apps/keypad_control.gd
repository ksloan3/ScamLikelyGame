# CITATIONS: 
# - referenced keypad tutorial https://www.youtube.com/watch?v=hhu6n6Bkd7w

extends Control

@onready var input_phone: Label = $VBoxContainer/Label

	
func keypad_type(digit):
	if len(input_phone.text) == 3 or len(input_phone.text) == 7:
		input_phone.text += "-"
	if len(input_phone.text) < 12:
		input_phone.text += str(digit)
		
func keypad_delete():
	if len(input_phone.text) > 0:
		input_phone.text = input_phone.text.substr(0, len(input_phone.text) - 1)
		

func _on_button_pressed() -> void:
	keypad_type(1)


func _on_button_2_pressed() -> void:
	keypad_type(2)


func _on_button_3_pressed() -> void:
	keypad_type(3)


func _on_button_4_pressed() -> void:
	keypad_type(4)


func _on_button_5_pressed() -> void:
	keypad_type(5)


func _on_button_6_pressed() -> void:
	keypad_type(6)


func _on_button_7_pressed() -> void:
	keypad_type(7)


func _on_button_8_pressed() -> void:
	keypad_type(8)

func _on_button_9_pressed() -> void:
	keypad_type(9)


func _on_button_back_pressed() -> void:
	keypad_delete()


func _on_button_0_pressed() -> void:
	keypad_type(0)


func _on_button_call_pressed() -> void:
	if input_phone.text == "911":
		input_phone.text = ""
		DialogueManager.show_dialogue_balloon(load("res://dialogue/911.dialogue"), "start")
		
	elif GameManager.check_phone_number(input_phone.text) == false:
		input_phone.text = ""
		DialogueManager.show_dialogue_balloon(load("res://dialogue/wrong_number.dialogue"), "start")
