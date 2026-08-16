class_name Minigame
extends Control

signal finished(win: bool)

var title := "Minigame"
var instruction := "Do something!"
var time_limit := 4.0

var active := false

func _enter_tree() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)

func start() -> void:
	active = true

func report(win: bool) -> void:
	if not active:
		return
	active = false
	finished.emit(win)

func make_label(text: String, font_size: int, color: Color) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	return l