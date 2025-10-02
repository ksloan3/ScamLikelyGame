extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameManager.stage == 1:
		$MargaretCollins.visible = true
	if GameManager.stage == 2:
		$CarlJenkins.visible = true
	if GameManager.stage == 3:
		$BrianJensen.visible = true
	if GameManager.stage == 4:
		$DanaMorales.visible = true
	if GameManager.stage == 5:
		$TashaReid.visible = true
	if GameManager.stage == 6:
		$PriyaNair.visible = true
	if GameManager.stage == 7:
		$MarcusAllen.visible = true
	if GameManager.stage == 8:
		$ElijahBrooks.visible = true
