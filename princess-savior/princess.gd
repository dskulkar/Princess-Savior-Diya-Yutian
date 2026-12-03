extends CharacterBody2D
@export var speed: float = 100.0
@export var acceleration:float = 0.05
@export var decelaration: float = 0.08
@onready var animated_sprite : AnimatedSprite2D = $AnimatedSprite2D
@export var knockback_distance: float= 120.0
var can_blast: bool = true
func _physics_process(delta:float)->void:
	_get_input()
	if velocity.x>0:
		animated_sprite.play("walk")
		animated_sprite.flip_h = false
	elif velocity.x<0:
		animated_sprite.flip_h = true

func _get_input()->void:
	if Input.is_action_pressed("move_right"):
		velocity.x=lerp(velocity.x,speed,acceleration)
	elif Input.is_action_pressed("move_left"):
		velocity.x = lerp(velocity.x, -speed, acceleration)
	else:
		velocity.x = lerp(velocity.x, 0.0, decelaration)
	if Input.is_action_pressed("move_down"):
		velocity.y = lerp(velocity.y, speed, acceleration)
	elif Input.is_action_pressed("move_up"):
		velocity.y = lerp(velocity.y, -speed, acceleration)
	else:
		velocity.y = lerp(velocity.y, 0.0, decelaration)
	
	move_and_slide()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if get_tree().get_meta("has_wand", false):
		var wand = get_node_or_null("Wand")
		if wand !=null:
			wand.visible = true
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var particles = get_node_or_null("Wand/GPUParticles2D")
	var hitbox = get_node_or_null("Wand/MagicHitbox")
	
	if particles == null:
			return
	
	if $Wand.visible and Input.is_key_pressed(KEY_R):
		particles.emitting = true
		

		
	if can_blast and hitbox != null:
		blast_birds_back(hitbox)
	else:
		if particles != null:
			particles.emitting = false
		

func blast_birds_back(hitbox: Area2D)->void:
	can_blast = false
	var targets = hitbox.get_overlapping_bodies() + hitbox.get_overlapping_areas()
	
	for target in targets:
		if target.is_in_group("birds") or "bird" in target.name.to_lower():
			var away_dir: Vector2 = (target.global_position-global_position).normalized()
			if target.has_method("hit_by_wand"):
				target.hit_by_wand(away_dir * knockback_distance)
			else:
				target.queue_free()
			target.global_position +=away_dir*knockback_distance
	
	await get_tree().create_timer(0.5).timeout
	can_blast = true

func _unhandled_input(event: InputEvent)-> void:
	if $Wand.visible and event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_R and can_blast:
			var particles = get_node_or_null("Wand/GPUParticles2D")
			var hitbox = get_node_or_null("Wand/MagicHitbox")
			if particles != null:
					particles.restart()
			if hitbox !=null:
					blast_birds_back(hitbox)
