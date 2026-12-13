extends Sprite2D


var dialogue = 0
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("action_key"):
		dialogue = dialogue + 1
		if dialogue == 1:
			$"../Label2".visible = false
			$"../Label3".visible = true
		if dialogue == 2:
			$"../Label3".visible = false
			$"../Label".visible = true
		if dialogue >= 1:
			$"../AudioStreamPlayer2".play()
