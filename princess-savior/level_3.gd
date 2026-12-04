extends Node2D

@onready var blue_candle = $BlueCandle
@onready var green_candle = $GreenCandle
@onready var purple_candle = $PurpleCandle

@onready var puzzle_panel = $CanvasLayer/PuzzlePanel

@onready var question_label = $CanvasLayer/PuzzlePanel/VBoxContainer/QuestionLabel
@onready var answer_a = $CanvasLayer/PuzzlePanel/VBoxContainer/AnswerA
@onready var answer_b = $CanvasLayer/PuzzlePanel/VBoxContainer/AnswerB
@onready var answer_c = $CanvasLayer/PuzzlePanel/VBoxContainer/AnswerC
@onready var feedback_label = $CanvasLayer/PuzzlePanel/VBoxContainer/FeedbackLabel

var current_candle: int = 0
var puzzle_open: bool = false

var solved_candles: Array[int] = []
var exit_unlocked: bool = false

var questions = {
	1: {
		"question": "What has keys but can't open locks?",
		"answers": ["A piano", "A door", "A book"],
		"correct": 0
	},
	2: {
		"question": "What number comes next? 2, 4, 8, 16, ?",
		"answers": ["24", "32", "18"],
		"correct": 1
	},
	3: {
		"question": "What shines at night but isn't a star?",
		"answers": ["The Sun", "The Moon", "A Cloud"],
		"correct": 1
	}
}


func _ready() -> void:
	puzzle_panel.hide()

	blue_candle.candle_interacted.connect(open_puzzle)
	green_candle.candle_interacted.connect(open_puzzle)
	purple_candle.candle_interacted.connect(open_puzzle)

	answer_a.pressed.connect(func(): check_answer(0))
	answer_b.pressed.connect(func(): check_answer(1))
	answer_c.pressed.connect(func(): check_answer(2))


func open_puzzle(candle_id: int) -> void:
	if puzzle_open:
		return

	if candle_id in solved_candles:
		return

	current_candle = candle_id
	puzzle_open = true

	var data = questions[candle_id]

	question_label.text = data["question"]
	answer_a.text = "A. " + data["answers"][0]
	answer_b.text = "B. " + data["answers"][1]
	answer_c.text = "C. " + data["answers"][2]

	feedback_label.text = ""

	puzzle_panel.show()


func check_answer(answer_index: int) -> void:
	if not puzzle_open:
		return

	var data = questions[current_candle]

	if answer_index == data["correct"]:

		match current_candle:
			1:
				blue_candle.light_candle()
			2:
				green_candle.light_candle()
			3:
				purple_candle.light_candle()

		if current_candle not in solved_candles:
			solved_candles.append(current_candle)

		puzzle_panel.hide()
		puzzle_open = false

		print("Candle ", current_candle, " solved!")
		print("Candles solved: ", solved_candles.size(), "/3")

		if solved_candles.size() == 3:
			exit_unlocked = true
			print("All riddles solved! Exit unlocked!")

	else:
		feedback_label.text = "Wrong answer! Try again."
