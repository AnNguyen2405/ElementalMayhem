extends Node



#high score from database
#controller 	
@onready var score_api_caller_blueprint: PackedScene = preload("res://Scene/Global/ScoreManager/score_api_caller.tscn")
var score_api_caller: Node
var global_high_score: int = 0
signal high_score_available

#high score of current game session
var current_score: int = 0
var high_score: int = 0
signal score_updated

signal game_concluded

func _ready() -> void:
	game_concluded.connect(update_leaderboard)
	score_api_caller = score_api_caller_blueprint.instantiate()
	add_child(score_api_caller)

func add_score(amount: int) -> void:
	current_score += amount
	# If current score beats the highscore, update it instantly
	if current_score > high_score:
		high_score = current_score
	score_updated.emit()
	# update global high score
	print("Score: ", current_score, " | Highscore: ", high_score)

func reset_score() -> void:
	current_score = 0

func update_leaderboard() -> void:
	if high_score > global_high_score:
		global_high_score = high_score
		score_api_caller.update_global_high_score()
