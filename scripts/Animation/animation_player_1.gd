extends AnimationPlayer




func _on_animation_finished(anim_name: StringName) -> void:
	$"../AnimationPlayer2".play("Cutscene2")
	$"../animation2".visible = true
	$"../animation2/BackgroundTitle2".visible = true
