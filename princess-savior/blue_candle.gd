
extends Area2D

signal candle_interacted(candle_id: int)

@export var candle_id: int = 1

@onready var candle_light: PointLight2D = $CandleLight
@onready var glow: Sprite2D = $Glow

var player_nearby: bool = false
var is_lit: bool = false


func _ready() -> void:
	candle_light.enabled = false
	glow.visible = false

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(_delta: float) -> void:
	if player_nearby and not is_lit:
		if Input.is_action_just_pressed("interact"):
			candle_interacted.emit(candle_id)


func light_candle() -> void:
	if is_lit:
		return

	is_lit = true
	candle_light.enabled = true
	glow.visible = true


func _on_body_entered(body: Node2D) -> void:
	if body.name == "princess":
		player_nearby = true


func _on_body_exited(body: Node2D) -> void:
	if body.name == "princess":
		player_nearby = false
