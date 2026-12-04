extends Area2D

var is_changing_scene: bool = false
var exit_unlocked: bool = false

@onready var diamond = $diamond
@onready var level = get_parent()


func _ready() -> void:
	diamond.modulate = Color(0.3, 0.3, 0.3, 1.0)

	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)


func _process(_delta: float) -> void:
	if exit_unlocked:
		return

	if level.get("exit_unlocked") == true:
		unlock_exit()


func unlock_exit() -> void:
	exit_unlocked = true
	diamond.modulate = Color.WHITE

	print("All riddles solved! Exit unlocked!")

	for body in get_overlapping_bodies():
		_on_body_entered(body)


func _on_body_entered(body: Node2D) -> void:
	if body.name != "princess" and body.name != "prince":
		return

	if not exit_unlocked:
		print("Solve all three riddles first!")
		return

	if not visible or is_changing_scene:
		return

	is_changing_scene = true

	get_tree().call_deferred(
		"change_scene_to_file",
		"res://level_4.tscn"
	)
