extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


<<<<<<< Updated upstream

	
	


func _on_body_entered(body: Node2D) -> void:
	print("entered: ", body.name)
	if body.name =="player":
		get_tree().change_scene_to_file.call_deferred("res://Scenes/Level 2.tscn")
=======
@export_file(".*tscn") var next_scene: String
func _on_body_entered(body: Node2D) -> void:
	if body.name == "princess":
		print("Princess found the diamond")
		get_tree().change_scene_to_file("res://Scenes/Level 2.tscn")
>>>>>>> Stashed changes
