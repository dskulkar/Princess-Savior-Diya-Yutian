extends Area2D

var is_changing_scene: bool = false
var exit_unlocked: bool = false
var player: Node2D

@onready var diamond = $diamond


func _ready() -> void:
	diamond.modulate = Color(0.3, 0.3, 0.3, 1.0)

	player = get_parent().get_node_or_null("princess")

	if player == null:
		player = get_parent().get_node_or_null("prince")

	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)


func _physics_process(_delta: float) -> void:
	if exit_unlocked:
		return

	if not is_instance_valid(player):
		return

	if not Input.is_key_pressed(KEY_R):
		return

	var wand = player.get_node_or_null("Wand")
	var hitbox = player.get_node_or_null("Wand/MagicHitbox")

	if wand == null or hitbox == null:
		return

	if not wand.visible:
		return

	var targets = hitbox.get_overlapping_bodies() + hitbox.get_overlapping_areas()

	for target in targets:
		if target.is_in_group("birds") or "bird" in target.name.to_lower():
			unlock_exit()
			break


func unlock_exit() -> void:
	exit_unlocked = true
	diamond.modulate = Color.WHITE

	print("Exit unlocked!")

	for body in get_overlapping_bodies():
		_on_body_entered(body)


func _on_body_entered(body: Node2D) -> void:
	if body.name != "princess" and body.name != "prince":
		return

	if not exit_unlocked:
		print("Attack the bird first!")
		return

	if not visible or is_changing_scene:
		return

	is_changing_scene = true

	get_tree().call_deferred(
		"change_scene_to_file",
		"res://level_3.tscn"
	)
