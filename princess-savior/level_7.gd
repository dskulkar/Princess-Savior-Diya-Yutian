extends Node2D

@export var dragon_speed: float = 40.0
@export var max_health: int = 5
@export var stop_distance: float = 30.0

@onready var princess: CharacterBody2D = $princess
@onready var princess_sprite: AnimatedSprite2D = $princess/AnimatedSprite2D

@onready var dragon: CharacterBody2D = $Dragon
@onready var dragon_sprite: AnimatedSprite2D = $Dragon/AnimatedSprite2D
@onready var health_bar: ProgressBar = $Dragon/HealthBar
@onready var detection_area: Area2D = $Dragon/detection_area

var player_chase: bool = false
var current_health: int = 5
var dragon_dead: bool = false
var r_was_pressed: bool = false
var flash_tween: Tween


func _ready() -> void:
	modulate.a = 0.0
	var fade = create_tween()
	fade.tween_property(self,"modulate:a",1.0,0.5)
	
	dragon_sprite.speed_scale = 1.0
	dragon_sprite.play("fire")

	current_health = max_health
	health_bar.min_value = 0
	health_bar.max_value = max_health
	health_bar.value = current_health

	if not detection_area.body_entered.is_connected(_on_detection_area_body_entered):
		detection_area.body_entered.connect(_on_detection_area_body_entered)

	if not detection_area.body_exited.is_connected(_on_detection_area_body_exited):
		detection_area.body_exited.connect(_on_detection_area_body_exited)

	print("Level 7 Ready!")


func _physics_process(delta: float) -> void:
	if dragon_dead:
		return

	if player_chase and is_instance_valid(princess):
		chase_princess(delta)

	check_magic_attack()


# Dragon movement
func chase_princess(delta: float) -> void:

	var target_position: Vector2 = princess_sprite.global_position
	var dragon_position: Vector2 = dragon_sprite.global_position

	var offset: Vector2 = target_position - dragon_position
	var distance: float = offset.length()
	var direction: Vector2 = offset.normalized()

	if distance > stop_distance:

		var movement: float = minf(
			dragon_speed * delta,
			distance - stop_distance
		)

		dragon.global_position += direction * movement

	# Change facing direction
	if direction.x > 0.01:
		dragon_sprite.flip_h = false

	elif direction.x < -0.01:
		dragon_sprite.flip_h = true


# Princess enters detection area
func _on_detection_area_body_entered(body: Node2D) -> void:
	if body == princess and not dragon_dead:

		player_chase = true

		print("Princess detected! Dragon chasing!")


# Princess leaves detection area
func _on_detection_area_body_exited(body: Node2D) -> void:
	if body == princess:

		player_chase = false

		print("Princess escaped! Dragon stopped!")


# R key attack
func check_magic_attack() -> void:

	var r_pressed: bool = Input.is_key_pressed(KEY_R)

	if r_pressed and not r_was_pressed:
		take_damage(1)

	r_was_pressed = r_pressed


# Dragon takes damage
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
		player_chase = false

		dragon_sprite.stop()

		await flash_tween.finished

		defeat_dragon()


# Dragon death
func defeat_dragon() -> void:

	dragon.queue_free()

	print("Dragon Defeated!")
