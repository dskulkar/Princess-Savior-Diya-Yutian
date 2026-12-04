extends CharacterBody2D

@export var speed: float = 80.0
var player: Node2D = null

func _ready()->void:
	player = get_tree().get_first_node_in_group("player")
	print("Bird ready! Player found: ", player, " |Speed:", speed)
func _physics_process(delta: float)->void:
	if is_instance_valid(player):
		var direction: Vector2 = global_position.direction_to(player.global_position)
		
		if has_node("AnimatedSprite2D"):
			$AnimatedSprite2D.flip_h = direction.x <0
		
		elif has_node("Sprite2D"):
			$Sprite2D.flip_h = direction.x <0
	
		velocity = direction * speed
		
		move_and_slide()
		
	
	
#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0


#func _physics_process(delta: float) -> void:
	# Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta

	# Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)

	#move_and_slide()
