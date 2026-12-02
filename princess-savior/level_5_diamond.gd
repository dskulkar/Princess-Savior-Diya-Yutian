
extends Area2D

var is_changing_scene: bool = false


func _ready() -> void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.name != "princess" and body.name != "prince":
		return

	if not visible or is_changing_scene:
		return

	is_changing_scene = true

	get_tree().call_deferred(
		"change_scene_to_file",
        "res://level_6.tscn"
	)
