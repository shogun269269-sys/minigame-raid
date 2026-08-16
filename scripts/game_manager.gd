extends Control

const MINIGAMES := [
	preload("res://minigames/mash.gd"),
	preload("res://minigames/reaction.gd"),
	preload("res://minigames/catch.gd"),
	preload("res://minigames/target.gd"),
	preload("res://minigames/math_pick.gd"),
	preload("res://minigames/memory.gd"),
]

enum State { INTRO, PLAYING, FLASH, OVER }

const BASE_LIVES := 3
const INTRO_TIME := 1.2
const FLASH_TIME := 0.9
const TIME_BAR_WIDTH := 460.0

var state := State.INTRO
var lives := BASE_LIVES
var score := 0
var wins_streak := 0
var speed_level := 0
var last_idx := -1

var minigame: Minigame = null
var timer_accum := 0.0
var time_left := 0.0
var total_time := 0.0

var play_area: Control
var instruction_label: Label
var score_label: Label
var hearts: HeartsDisplay
var time_bar: ColorRect
var overlay: ColorRect
var overlay_label: Label

func _ready() -> void:
	var bg := ColorRect.new()
	bg.color = Color(0.07, 0.07, 0.15)
	bg.position = Vector2.ZERO
	bg.size = Vector2(1280, 720)
	add_child(bg)

	play_area = Control.new()
	play_area.position = Vector2.ZERO
	play_area.size = Vector2(1280, 720)
	add_child(play_area)

	score_label = make_label("Score: 0", 28, Color.WHITE)
	score_label.position = Vector2(20, 8)
	score_label.size = Vector2(300, 40)
	score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	add_child(score_label)

	hearts = HeartsDisplay.new()
	hearts.position = Vector2(1280.0 - 20.0 - 3.0 * 46.0, 10)
	hearts.size = Vector2(3.0 * 46.0, 40)
	hearts.max_lives = BASE_LIVES
	hearts.lives = lives
	add_child(hearts)

	instruction_label = make_label("", 34, Color(1.0, 0.9, 0.4))
	instruction_label.position = Vector2(0, 92)
	instruction_label.size = Vector2(1280, 50)
	add_child(instruction_label)

	var tbg := ColorRect.new()
	tbg.color = Color(0.25, 0.25, 0.35)
	tbg.position = Vector2(640.0 - TIME_BAR_WIDTH / 2.0, 156)
	tbg.size = Vector2(TIME_BAR_WIDTH, 16)
	add_child(tbg)

	time_bar = ColorRect.new()
	time_bar.color = Color(1.0, 0.35, 0.3)
	time_bar.position = tbg.position
	time_bar.size = tbg.size
	add_child(time_bar)

	overlay = ColorRect.new()
	overlay.color = Color(0, 0, 0, 0.55)
	overlay.position = Vector2.ZERO
	overlay.size = Vector2(1280, 720)
	overlay.visible = false
	add_child(overlay)

	overlay_label = make_label("", 64, Color.WHITE)
	overlay_label.position = Vector2(0, 190)
	overlay_label.size = Vector2(1280, 360)
	add_child(overlay_label)

	start_game()

func make_label(text: String, font_size: int, color: Color) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	return l

func start_game() -> void:
	lives = BASE_LIVES
	score = 0
	wins_streak = 0
	speed_level = 0
	update_hud()
	next_round()

func next_round() -> void:
	var idx := randi_range(0, MINIGAMES.size() - 1)
	if MINIGAMES.size() > 1:
		while idx == last_idx:
			idx = randi_range(0, MINIGAMES.size() - 1)
	last_idx = idx

	minigame = MINIGAMES[idx].new()
	minigame.finished.connect(on_minigame_result)
	var reduction := float(speed_level) * 0.25
	minigame.time_limit = maxf(1.2, minigame.time_limit - reduction)
	play_area.add_child(minigame)

	instruction_label.text = minigame.instruction
	overlay_label.add_theme_color_override("font_color", Color.WHITE)
	overlay_label.text = "GET READY!"
	overlay.visible = true
	state = State.INTRO
	timer_accum = 0.0

func begin_minigame() -> void:
	state = State.PLAYING
	overlay.visible = false
	time_left = minigame.time_limit
	total_time = time_left
	update_time_bar()
	minigame.start()

func on_minigame_result(win: bool) -> void:
	if state != State.PLAYING:
		return
	state = State.FLASH
	timer_accum = 0.0
	if win:
		score += 1
		wins_streak += 1
		if wins_streak >= 3:
			wins_streak = 0
			speed_level += 1
		overlay_label.add_theme_color_override("font_color", Color(0.3, 1.0, 0.4))
		overlay_label.text = "GOOD!"
	else:
		lives -= 1
		overlay_label.add_theme_color_override("font_color", Color(1.0, 0.3, 0.3))
		overlay_label.text = "WRONG!"
	overlay.visible = true
	update_hud()

func after_flash() -> void:
	if minigame != null:
		minigame.queue_free()
		minigame = null
	if lives <= 0:
		game_over()
	else:
		next_round()

func game_over() -> void:
	state = State.OVER
	PlayerData.submit_score(score)
	overlay_label.add_theme_color_override("font_color", Color.WHITE)
	overlay_label.text = "GAME OVER\n\nScore: %d\nBest: %d\n\nENTER = play again    ESC = menu" % [score, PlayerData.best_score]
	overlay.visible = true

func update_hud() -> void:
	score_label.text = "Score: %d" % score
	hearts.lives = lives
	hearts.queue_redraw()

func update_time_bar() -> void:
	if total_time > 0.0:
		time_bar.size.x = TIME_BAR_WIDTH * clampf(time_left / total_time, 0.0, 1.0)

func _process(delta: float) -> void:
	match state:
		State.INTRO:
			timer_accum += delta
			if timer_accum >= INTRO_TIME:
				begin_minigame()
		State.PLAYING:
			time_left -= delta
			update_time_bar()
			if time_left <= 0.0:
				time_left = 0.0
				on_minigame_result(false)
		State.FLASH:
			timer_accum += delta
			if timer_accum >= FLASH_TIME:
				after_flash()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://scenes/menu.tscn")
	elif state == State.OVER and event.is_action_pressed("ui_accept"):
		get_tree().reload_current_scene()