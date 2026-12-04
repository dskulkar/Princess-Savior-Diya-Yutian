extends CharacterBody2D
@export var speed: float = 100.0
@export var acceleration:float = 0.05
@export var decelaration: float = 0.08
@onready var animated_sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var Wand_pivot: Node2D = $Wand
@onready var wand_offset_x: float = abs(Wand_pivot.position.x)
@export var knockback_distance: float= 120.0
var can_blast: bool = true
func _physics_process(delta:float)->void:
	_get_input()
	if velocity.x>0:
		animated_sprite.play("walk")
		animated_sprite.flip_h = false
		Wand_pivot.position.x = wand_offset_x
		Wand_pivot.scale.x = 1.0
	elif velocity.x<0:
		animated_sprite.flip_h = true
		Wand_pivot.position.x = -wand_offset_x
		Wand_pivot.scale.x = -1.0

	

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
		particles.restart()
		Wand_pivot.rotation_degrees = -25.0 * Wand_pivot.scale.x
		var wand_tween = create_tween()
		wand_tween.tween_property(Wand_pivot,"rotation_degrees", 0.0, 0.15)
		animated_sprite.scale = Vector2(1.25, 0.8)
		var tween = create_tween()
		tween.tween_property(animated_sprite,"scale", Vector2(1.0,1.0), 0.15)
			
		if hitbox !=null:
					blast_birds_back(hitbox)
					blast_dragonenemy_back(hitbox)
	if $Wand.visible and Input.is_key_pressed(KEY_R):
		particles.emitting = true	
		if can_blast and hitbox != null:
			blast_birds_back(hitbox)
		else:
			if particles != null:
				particles.emitting = false
			
func blast_dragonenemy_back(hitbox: Area2D)-> void:
	can_blast = false
	var targets = hitbox.get_overlapping_bodies() + hitbox.get_overlapping_areas()
	
	for target in targets:
		if target.is_in_group("Dragon enemy") or "dragon enemy" in target.name.to_lower():
			var away_dir: Vector2 = (target.global_position-global_position).normalized()
			if target.has_method("hit_by_wand"):
				target.hit_by_wand(away_dir * knockback_distance)
			else:
				target.queue_free()
			target.global_position +=away_dir*knockback_distance
	
	await get_tree().create_timer(0.5).timeout
	can_blast = true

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

#func input(event: InputEvent)-> void:
	#if $Wand.visible and event is InputEventKey and event.pressed and not event.echo:
	#	if event.keycode == KEY_R and can_blast:
		#	var particles = get_node_or_null("Wand/GPUParticles2D")
		#	var hitbox = get_node_or_null("Wand/MagicHitbox")
			#if particles != null:
					#particles.restart()
					#Wand_pivot.rotation_degrees = -25.0 * Wand_pivot.scale.x
					#var wand_tween = create_tween()
					#wand_tween.tween_property(Wand_pivot,"rotation_degrees", 0.0, 0.15)
					#animated_sprite.scale = Vector2(1.25, 0.8)
					#var tween = create_tween()
					#tween.tween_property(animated_sprite,"scale", Vector2(1.0,1.0), 0.15)
		#	if hitbox !=null:
				#	blast_birds_back(hitbox)
					#blast_dragonenemy_back(hitbox)
