extends Button


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	if !get_parent().get_node("Keypad"):
		var keypad_scene = load("res://scenes/apps/keypad.tscn")
		var keypad = keypad_scene.instantiate()
		add_sibling(keypad)
	else:
		get_parent().get_node("Keypad").queue_free()
