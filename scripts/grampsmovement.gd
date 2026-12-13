extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


const SPEED = 80
const JUMP_VELOCITY = -320

var currentjump = 0
var currentspeed = 0

@onready var skatejump: AudioStreamPlayer = $skatejump
@onready var jump: AudioStreamPlayer = $jump


func _physics_process(delta: float) -> void:
	#while running
	if Input.is_action_pressed("running"):
		currentjump = JUMP_VELOCITY + 60 - global.upgradedjump
		currentspeed = SPEED + 90 + global.upgradedspeed
	else:
		currentjump = JUMP_VELOCITY - global.upgradedjump
		currentspeed = SPEED + global.upgradedspeed
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_released("move_up") and velocity.y < 0:
		velocity.y = currentjump/10
		
	if Input.is_action_just_pressed("move_up") and is_on_floor():
		velocity.y = currentjump
		if Input.is_action_pressed("running"):
			skatejump.play()
		else:
			jump.play()


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_right", "move_left")
	
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true


	if is_on_floor():
		if direction == 0:
			animated_sprite_2d.play("idle")
		else: 
			if Input.is_action_pressed("running"):
				animated_sprite_2d.play("skate")
			else:
				animated_sprite_2d.play("run")
	else:
		if Input.is_action_pressed("running"):
			animated_sprite_2d.play("skate")
		else:
			animated_sprite_2d.play("jump")
	
	if direction:
		velocity.x = direction * currentspeed
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if global.death == 1:
		$AnimatedSprite2D.visible = false
		$Death.visible = true
		$CollisionShape2D.disabled = true
	else:
		$AnimatedSprite2D.visible = true
		$Death.visible = false
		$CollisionShape2D.disabled = false


	move_and_slide()


func _on_enter_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
