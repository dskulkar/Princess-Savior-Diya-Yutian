extends Control


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://opening_cutscene.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")
