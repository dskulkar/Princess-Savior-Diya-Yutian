
extends Node2D

@onready var princess = $princess
@onready var princess_sprite = $princess/AnimatedSprite2D
@onready var animation_player = $AnimationPlayer
@onready var confetti: GPUParticles2D = $Confetti

@onready var victory_music: AudioStreamPlayer = $VictoryMusic

@onready var victory_label = $CanvasLayer/VictoryLabel
@onready var story_label = $CanvasLayer/StoryLabel
@onready var play_again_button = $CanvasLayer/PlayAgainButton
@onready var main_menu_button = $CanvasLayer/MainMenuButton


func _ready() -> void:
	victory_label.hide()
	story_label.hide()
	play_again_button.hide()
	main_menu_button.hide()

	confetti.emitting = false

	play_again_button.pressed.connect(_on_play_again_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)

	# Stop background music if supported
	var music_manager = get_node_or_null("/root/MusicManager")
	if music_manager and music_manager.has_method("stop"):
		music_manager.stop()

	# Play victory music
	victory_music.play()

	princess.process_mode = Node.PROCESS_MODE_DISABLED
	princess_sprite.process_mode = Node.PROCESS_MODE_ALWAYS

	princess_sprite.flip_h = false
	princess_sprite.play("walk")

	animation_player.play("victory")

	await get_tree().create_timer(2.0).timeout
	princess_sprite.stop()

	if animation_player.is_playing():
		await animation_player.animation_finished

	victory_label.show()
	story_label.show()
	play_again_button.show()
	main_menu_button.show()

	confetti.restart()
	confetti.emitting = true


func _on_play_again_pressed() -> void:
	victory_music.stop()
	get_tree().change_scene_to_file(
		"res://opening_cutscene.tscn"
	)


func _on_main_menu_pressed() -> void:
	victory_music.stop()
	get_tree().change_scene_to_file(
		"res://Scenes/Menu.tscn"
	)
