extends Area2D


var interact = false

func _on_body_entered(body: Node2D) -> void:
	interact = true




func _on_body_exited(body: Node2D) -> void:
	interact = false

func _process(delta: float) -> void:
	if interact == true:
		$"../Gramps/enterlabel".visible = true
		if Input.is_action_just_pressed("action_key"):
			get_tree().change_scene_to_file("res://game/dungeon_3.tscn")
			global.coins = global.coins_added
			global.coins_added = 0
	else:
		$"../Gramps/enterlabel".visible = false
