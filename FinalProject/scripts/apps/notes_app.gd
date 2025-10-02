extends Button


# Called every frame. 'delta' is the elapsed time since the previous frame.



func _on_pressed() -> void:
	if !get_parent().get_node("Notes"):
		var notes_scene = load("res://scenes/apps/notes.tscn")
		var notes = notes_scene.instantiate()
		add_sibling(notes)
	else:
		get_parent().get_node("Notes").queue_free()
