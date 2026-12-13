extends Node2D


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://game/Cutscene.tscn")



func _on_fart_pressed() -> void:
	var fart = randi_range(1,4)
	if fart == 1:
		$fart1.play()
	elif fart == 2:
		$fart2.play()
	elif fart == 3:
		$fart3.play()
	else:
		$fart4.play()
