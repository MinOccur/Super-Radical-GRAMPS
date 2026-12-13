extends Area2D


var interact = false


func _on_body_entered(body: Node2D) -> void:
	interact = true


func _on_body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	interact = false

func _process(delta: float) -> void:
	if interact == true:
		$"../Gramps/enterlabel".visible = true
		if Input.is_action_just_pressed("action_key"):
			get_tree().change_scene_to_file("res://game/shop_2.tscn")
			global.coins = global.coins_added
			global.coins_added = 0
	else:
		$"../Gramps/enterlabel".visible = false
