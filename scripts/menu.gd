extends Control

var started := false

func _ready() -> void:
	var bg := ColorRect.new()
	bg.color = Color(0.07, 0.07, 0.15)
	bg.position = Vector2.ZERO
	bg.size = Vector2(1280, 720)
	add_child(bg)

	var title := make_label("MINIGAME RAID!", 96, Color(1.0, 0.85, 0.2))
	title.position = Vector2(0, 90)
	title.size = Vector2(1280, 140)
	add_child(title)

	var sub := make_label("WarioWare-style microgames in Godot 4", 30, Color(0.7, 0.75, 0.9))
	sub.position = Vector2(0, 220)
	sub.size = Vector2(1280, 50)
	add_child(sub)

	var desc := make_label(
		"Each round you have only a few seconds to complete the task.\nThe game speeds up after every 3 wins. You have 3 lives.",
		26, Color(0.85, 0.85, 0.9))
	desc.position = Vector2(0, 300)
	desc.size = Vector2(1280, 100)
	add_child(desc)

	var controls := make_label(
		"Controls: SPACE / mouse / arrows depending on the task\nENTER = start, ESC = back to menu",
		22, Color(0.6, 0.65, 0.75))
	controls.position = Vector2(0, 400)
	controls.size = Vector2(1280, 70)
	add_child(controls)

	var start := Button.new()
	start.text = "START (ENTER)"
	start.position = Vector2(540, 500)
	start.size = Vector2(200, 64)
	start.add_theme_font_size_override("font_size", 28)
	start.pressed.connect(_on_start)
	add_child(start)

	var games := make_label("6 microgames: mash, wait, catch, click, pick, repeat", 20, Color(0.5, 0.55, 0.65))
	games.position = Vector2(0, 620)
	games.size = Vector2(1280, 40)
	add_child(games)

func make_label(text: String, font_size: int, color: Color) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	return l

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		_on_start()

func _on_start() -> void:
	if started:
		return
	started = true
	get_tree().change_scene_to_file("res://scenes/game.tscn")