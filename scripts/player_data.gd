extends Node

const SAVE_PATH := "user://minigame_raid.cfg"

var best_score := 0

func _ready() -> void:
	load_data()

func load_data() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) == OK:
		best_score = cfg.get_value("stats", "best_score", 0)

func save_data() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("stats", "best_score", best_score)
	cfg.save(SAVE_PATH)

func submit_score(score: int) -> void:
	if score > best_score:
		best_score = score
		save_data()
