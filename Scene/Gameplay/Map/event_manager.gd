extends Node

signal boss_condition_met
signal enemy_killed

const BOSS_TIME_THRESHOLD: float = 60.0
const BOSS_KILL_THRESHOLD: int = 5

var game_time: float = 0.0
var kill_count: int = 0
var is_boss_ready: bool = false

func _ready() -> void:
	enemy_killed.connect(add_kill)

func _process(delta: float) -> void:
	if is_boss_ready:
		return
	game_time += delta
	_check_boss_condition()

func add_kill() -> void:
	kill_count += 1
	_check_boss_condition()

func _check_boss_condition() -> void:
	var condition = not is_boss_ready and (game_time >= BOSS_TIME_THRESHOLD or kill_count >= BOSS_KILL_THRESHOLD)
	if condition:
		is_boss_ready = true
		boss_condition_met.emit()
