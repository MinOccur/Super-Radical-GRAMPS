extends AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

var hints = 1
var cutscene = 1
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("action_key"):
		cutscene = cutscene + 1
		if cutscene == 2:
			hints = 2
			$"../Hint".visible = false
			$"../cutscene1".visible = false
			$"../cutscene2".visible = true
			$"../Cutscene".pitch_scale = 1.36
			play("Cutscene2")
		if cutscene == 3:
			hints = 3
			$"../Hint2".visible = false
			$"../cutscene2".visible = false
			$"../cutscene3".visible = true
			$"../Cutscene".pitch_scale = 1.16
			play("Cutscene3")
		if cutscene == 4:
			$"../Hint3".visible = false
			$"../Fade in".visible = true
			$"../Fadein".play("Fade In")
			$"../Cutscene".pitch_scale = 0.7

func _on_animation_finished(anim_name: StringName) -> void:
	if hints == 1:
		$"../Hint".visible = true
	if hints == 2:
		$"../Hint2".visible = true
	if hints == 3:
		$"../Hint3".visible = true
