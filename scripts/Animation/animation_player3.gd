extends AnimationPlayer





func _on_animation_finished(anim_name: StringName) -> void:
	$"../AnimationPlayer2".play('fade')
