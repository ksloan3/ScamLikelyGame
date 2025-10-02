extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.


func increase_val(num:float):
	$CanvasLayer/ProgressBar.value += num
	
func get_value():
	return $CanvasLayer/ProgressBar.value
	
func visible(b:bool):
	$CanvasLayer.visible = b
