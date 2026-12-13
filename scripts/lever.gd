extends Area2D


var interact = false



func _on_body_entered(body: Node2D) -> void:
	interact = true


func _on_body_exited(body: Node2D) -> void:
	interact = false

func _process(delta: float) -> void:
	if interact == true:
		$"../../Gramps/pulllabel".visible = true
		if Input.is_action_just_pressed("action_key"):
			$"../lever1".visible = false
			$"../lever2".visible = true
			$"../../Map/show".visible = true
			$"../../AnimationPlayer".play("turn_on")
			set_process(false)
			$"../../Gramps/pulllabel".visible = false
	else:
		$"../../Gramps/pulllabel".visible = false
