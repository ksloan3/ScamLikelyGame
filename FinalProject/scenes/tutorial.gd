extends Node

var labels_visible := false

func _ready():  
	$Button.pressed.connect(on_button_clicked)  

	$EmailTutorial.visible = false
	$NotesTutorial.visible = false
	$PhoneTutorial.visible = false
	$ContactsTutorial.visible = false

func on_button_clicked():
	labels_visible = !labels_visible

	$EmailTutorial.visible = labels_visible
	$NotesTutorial.visible = labels_visible
	$PhoneTutorial.visible = labels_visible
	$ContactsTutorial.visible = labels_visible
