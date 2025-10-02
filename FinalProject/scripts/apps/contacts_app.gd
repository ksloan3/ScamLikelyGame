extends Button


# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_pressed() -> void:
	if !get_parent().get_node("Contacts"):
		var contacts_scene = load("res://scenes/apps/contacts.tscn")
		var contacts = contacts_scene.instantiate()
		add_sibling(contacts)
	else:
		get_parent().get_node("Contacts").queue_free()
