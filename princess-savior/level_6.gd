
extends Node2D

@export var dragon_speed: float = 40.0

@onready var princess: CharacterBody2D = $princess
@onready var dragon: CharacterBody2D = $Dragon
@onready var dragon_sprite: AnimatedSprite2D = $Dragon/AnimatedSprite2D
@onready var attack_area: Area2D = $Dragon/AttackArea


func _ready() -> void:
	dragon_sprite.play("walk")

	if not attack_area.body_entered.is_connected(_on_dragon_attack):
		attack_area.body_entered.connect(_on_dragon_attack)


func _physics_process(delta: float) -> void:

	var direction: Vector2 = (
		princess.global_position - dragon.global_position
	).normalized()

	var distance: float = dragon.global_position.distance_to(
		princess.global_position
	)

	if distance > 30.0:
		dragon.global_position = dragon.global_position.move_toward(
			princess.global_position,
			dragon_speed * delta
		)

		dragon_sprite.play("walk")
	else:
		dragon_sprite.pause()

	if direction.x > 0.01:
		dragon_sprite.flip_h = false
	elif direction.x < -0.01:
		dragon_sprite.flip_h = true


func _on_dragon_attack(body: Node2D) -> void:
	if body == princess:
		print("Dragon caught the princess!")
