extends CharacterBody2D

const SPEED = 50
const JUMP_VELOCITY = -800.0

func _physics_process(delta: float) -> void:
	velocity.x = 400
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		for i in 4:
			velocity.y *= 0.8
	
	move_and_slide()
