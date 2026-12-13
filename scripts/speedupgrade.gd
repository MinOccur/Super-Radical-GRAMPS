extends Area2D


var interact = false

func _on_body_entered(body: Node2D) -> void:
	interact = true
	$"../AnimationPlayer2".play("floatup")


func _on_body_exited(body: Node2D) -> void:
	interact = false
	$"../AnimationPlayer2".play("floatdown")

func _process(delta: float) -> void:
	if interact == true:
		$"../Gramps/buylabel".visible = true
		if global.coins >= 1:
			if Input.is_action_just_pressed("action_key"):
				global.coins = global.coins - 1
				$"../buysound".play()
				global.upgradedspeed = global.upgradedspeed + 10
		else:
			if Input.is_action_just_pressed("action_key"):
				$"../notbuysound".play()
				$"../AnimationPlayer2".play("cannotbuy")
	else:
		$"../Gramps/buylabel".visible = false
