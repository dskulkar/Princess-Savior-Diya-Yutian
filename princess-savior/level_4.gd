
extends Node2D

@onready var green_diamond = $GreenDiamond
@onready var blue_diamond = $BlueDiamond
@onready var pink_diamond = $PinkDiamond
@onready var yellow_diamond = $YellowDiamond
@onready var purple_diamond = $PurpleDiamond
@onready var big_diamond = $Area2D

@onready var diamond_counter: Label = $CanvasLayer/Label

var total_diamonds: int = 5
var collected_diamonds: int = 0
var exit_unlocked: bool = false


func _ready() -> void:
	modulate.a = 0.0
	var fade = create_tween()
	fade.tween_property(self,"modulate:a",1.0,0.5)
	
	green_diamond.diamond_collected.connect(_on_diamond_collected)
	blue_diamond.diamond_collected.connect(_on_diamond_collected)
	pink_diamond.diamond_collected.connect(_on_diamond_collected)
	yellow_diamond.diamond_collected.connect(_on_diamond_collected)
	purple_diamond.diamond_collected.connect(_on_diamond_collected)

	big_diamond.modulate = Color(0.4, 0.4, 0.4, 1.0)

	update_counter()


func _on_diamond_collected() -> void:
	collected_diamonds += 1

	update_counter()

	print("Diamonds: ", collected_diamonds, "/", total_diamonds)

	if collected_diamonds >= total_diamonds:
		unlock_exit()


func update_counter() -> void:
	diamond_counter.text = "Diamonds: %d/%d" % [
		collected_diamonds,
		total_diamonds
	]


func unlock_exit() -> void:
	exit_unlocked = true
	big_diamond.modulate = Color.WHITE
	diamond_counter.modulate = Color.GREEN

	print("All diamonds collected! Exit unlocked!")
