# CITATIONS: 
# - click+drag https://www.reddit.com/r/godot/comments/1brmbuk/how_to_set_up_click_and_drag/

extends Node2D

const SPEED:int = 30

var has_mouse:bool = false

func _ready() -> void:
	GameManager.held_object = self
	top_level = true
	
func _process(delta):
	if Input.is_action_just_released("left_click"):
		GameManager.holding_object = false
		has_mouse = false
	elif has_mouse and Input.is_action_pressed("left_click"):
		GameManager.held_object = self
		top_level = true
		GameManager.holding_object = true
		global_position = global_position.lerp(get_global_mouse_position(), SPEED*delta)
	
	if GameManager.held_object != self:
		top_level = false

func _on_area_2d_mouse_entered() -> void:
	if !GameManager.holding_object:
		has_mouse = true


func _on_area_2d_mouse_exited() -> void:
	if !GameManager.holding_object:
		has_mouse = false
		

		
func _on_exit_pressed() -> void:
	queue_free()
