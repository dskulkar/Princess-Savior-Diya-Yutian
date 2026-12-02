
extends Area2D

signal diamond_collected

var player_nearby: bool = false
var collected: bool = false


func _ready() -> void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

	if not body_exited.is_connected(_on_body_exited):
		body_exited.connect(_on_body_exited)

	print("Diamond ready: ", name)


func _process(_delta: float) -> void:
	if player_nearby and not collected:
		if Input.is_action_just_pressed("interact"):
			collect_diamond()


func collect_diamond() -> void:
	if collected:
		return

	collected = true

	print("Collected: ", name)

	diamond_collected.emit()
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.name == "princess" or body.name == "prince":
		player_nearby = true
		print("Near diamond: ", name)


func _on_body_exited(body: Node2D) -> void:
	if body.name == "princess" or body.name == "prince":
		player_nearby = false
