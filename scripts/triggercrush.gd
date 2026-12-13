extends Area2D




func _on_body_entered(body: Node2D) -> void:
	$"../AnimationPlayer2".play("crush")
