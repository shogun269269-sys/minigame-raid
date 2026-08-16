extends Minigame

var a := 0
var b := 0
var chosen := false
var left_label: Label
var right_label: Label

func _init() -> void:
	title = "PICK!"
	instruction = "Which number is BIGGER? (arrows ← →)"
	time_limit = 4.0

func _ready() -> void:
	a = randi_range(2, 99)
	b = randi_range(2, 99)
	if a == b:
		b = (b % 97) + 2

	left_label = make_label(str(a), 110, Color(0.4, 0.8, 1.0))
	left_label.position = Vector2(90, 280)
	left_label.size = Vector2(440, 180)
	add_child(left_label)

	right_label = make_label(str(b), 110, Color(1.0, 0.6, 0.3))
	right_label.position = Vector2(750, 280)
	right_label.size = Vector2(440, 180)
	add_child(right_label)

	var hint := make_label("←       →", 60, Color(0.5, 0.55, 0.7))
	hint.position = Vector2(0, 480)
	hint.size = Vector2(1280, 80)
	add_child(hint)

func _input(event: InputEvent) -> void:
	if not active or chosen:
		return
	var pick := -1
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_LEFT:
			pick = 0
		elif event.keycode == KEY_RIGHT:
			pick = 1
	if pick < 0:
		return
	chosen = true
	var larger := 0 if a > b else 1
	report(pick == larger)