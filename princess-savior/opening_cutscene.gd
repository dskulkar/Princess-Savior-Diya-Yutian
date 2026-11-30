extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var skip_button: Button = $SkipButton

var is_changing_scene: bool = false

const LEVEL_1_PATH: String = "res://level_1.tscn"
const WAIT_TIME: float = 3.0


func _ready() -> void:
	skip_button.pressed.connect(_on_skip_button_pressed)

	animation_player.animation_finished.connect(
		_on_animation_finished
	)

	animation_player.play("dragon_steal_crown")


func _on_skip_button_pressed() -> void:
	go_to_level_1()


func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == &"dragon_steal_crown":
		await get_tree().create_timer(WAIT_TIME).timeout

		if not is_changing_scene:
			go_to_level_1()


func go_to_level_1() -> void:
	if is_changing_scene:
		return

	is_changing_scene = true
	animation_player.stop()

	get_tree().change_scene_to_file(LEVEL_1_PATH)
