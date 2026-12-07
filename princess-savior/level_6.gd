
extends Node2D

@export var dragon_speed: float = 40.0
@export var max_health: int = 5
@export var attack_range: float = 300.0

@onready var princess: CharacterBody2D = $princess
@onready var dragon: CharacterBody2D = $Dragon
@onready var dragon_sprite: AnimatedSprite2D = $Dragon/AnimatedSprite2D
@onready var attack_area: Area2D = $Dragon/AttackArea
@onready var health_bar: ProgressBar = $Dragon/HealthBar

var current_health: int = 5
var dragon_dead: bool = false
var r_was_pressed: bool = false
var flash_tween: Tween


func _ready() -> void:
	modulate.a = 0.0
	var fade = create_tween()
	fade.tween_property(self,"modulate:a",1.0,0.5)
	
	dragon_sprite.speed_scale = 1.0
	dragon_sprite.play("walk")

	current_health = max_health
	health_bar.min_value = 0
	health_bar.max_value = max_health
	health_bar.value = current_health

	if not attack_area.body_entered.is_connected(_on_dragon_attack):
		attack_area.body_entered.connect(_on_dragon_attack)

	print("Level 6 Ready!")


func _physics_process(delta: float) -> void:
	if dragon_dead:
		return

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

	if direction.x > 0.01:
		dragon_sprite.flip_h = false
	elif direction.x < -0.01:
		dragon_sprite.flip_h = true

	check_magic_attack()


func check_magic_attack() -> void:
	var r_pressed: bool = Input.is_key_pressed(KEY_R)

	if r_pressed and not r_was_pressed:
		print("R key detected!")
		take_damage(1)

	r_was_pressed = r_pressed


func take_damage(amount: int) -> void:
	if dragon_dead or current_health <= 0:
		return

	current_health = maxi(0, current_health - amount)
	health_bar.value = current_health

	print("Dragon HP: ", current_health)

	if flash_tween != null:
		flash_tween.kill()

	# Flash red
	dragon_sprite.modulate = Color(1.0, 0.1, 0.1, 1.0)

	flash_tween = create_tween()

	flash_tween.tween_property(
		dragon_sprite,
		"modulate",
		Color.WHITE,
		0.25
	)

	if current_health <= 0:
		dragon_dead = true
		dragon_sprite.stop()

		await flash_tween.finished

		defeat_dragon()


func defeat_dragon() -> void:
	dragon.queue_free()
	print("Dragon Defeated!")


func _on_dragon_attack(body: Node2D) -> void:
	if dragon_dead:
		return

	if body == princess:
		print("Dragon caught the princess!")
