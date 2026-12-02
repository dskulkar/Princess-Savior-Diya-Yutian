
extends CanvasLayer

@export var level_title: String = ""
@export_multiline var level_instructions: String = ""

@onready var hint_panel: Panel = $HintPanel
@onready var hint_prompt: Label = $HintPrompt
@onready var title_label: Label = $HintPanel/TitleLabel
@onready var instructions_label: Label = $HintPanel/InstructionsLabel


func _ready() -> void:
	hint_panel.hide()
	hint_prompt.text = "Q - Hints"

	if not level_title.is_empty():
		title_label.text = level_title

	if not level_instructions.is_empty():
		instructions_label.text = level_instructions


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.is_action_pressed("toggle_hints") and not event.echo:

			hint_panel.visible = not hint_panel.visible

			if hint_panel.visible:
				hint_prompt.text = "Q - Close Hints"
			else:
				hint_prompt.text = "Q - Hints"

			get_viewport().set_input_as_handled()
