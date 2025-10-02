extends Button


# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://Emailthings/scenes/email_screen.tscn")
	#var email_scene = load("res://Emailthings/scenes/email_screen.tscn")
	#var email = email_scene.instantiate()
	#add_sibling(email)
