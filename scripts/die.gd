extends Area2D

var cameraposition = 1


func _on_body_entered(body: Node2D) -> void:
	$Timer.start()
	global.death = 1
	cameraposition = body.get_parent()
	body.get_node("Camera2D").reparent(cameraposition)
	$AudioStreamPlayer.play()

func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()
	global.death = 0
	global.coins_added = 0
