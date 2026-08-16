extends Minigame

var needed := 20
var count := 0
var bar: ColorRect
var count_label: Label

func _init() -> void:
	title = "MASH!"
	instruction = "Press SPACE %d times!" % needed
	time_limit = 5.0

func _ready() -> void:
	var bar_bg := ColorRect.new()
	bar_bg.color = Color(0.2, 0.2, 0.3)
	bar_bg.position = Vector2(340, 600)
	bar_bg.size = Vector2(600, 30)
	add_child(bar_bg)

	bar = ColorRect.new()
	bar.color = Color(1.0, 0.6, 0.1)
	bar.position = Vector2(340, 600)
	bar.size = Vector2(0, 30)
	add_child(bar)

	count_label = make_label("0 / %d" % needed, 40, Color.WHITE)
	count_label.position = Vector2(0, 360)
	count_label.size = Vector2(1280, 70)
	add_child(count_label)

	var prompt := make_label("MASH!", 110, Color(1.0, 0.85, 0.2))
	prompt.position = Vector2(0, 180)
	prompt.size = Vector2(1280, 130)
	add_child(prompt)

func _input(event: InputEvent) -> void:
	if not active:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_advance()
	elif event is InputEventKey and event.pressed and not event.echo:
		_advance()

func _advance() -> void:
	count += 1
	count_label.text = "%d / %d" % [count, needed]
	bar.size.x = float(count) / float(needed) * 600.0
	if count >= needed:
		report(true)