extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate.a = 0.0
	var fade = create_tween()
	fade.tween_property(self,"modulate:a",1.0,0.5)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
