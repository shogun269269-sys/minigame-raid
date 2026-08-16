extends Minigame

enum Phase { SHOW, INPUT }

var phase := Phase.SHOW
var seq: Array[int] = []
var seq_len := 3
var show_index := 0
var input_index := 0
var step_timer := 0.0
var show_interval := 0.55
var pads: Array[ArrowPad] = []
var status_label: Label
var done := false

func _init() -> void:
	title = "REPEAT!"
	instruction = "Repeat the arrow sequence!"
	time_limit = 9.0

func _ready() -> void:
	seq.resize(seq_len)
	for i in range(seq_len):
		seq[i] = randi_range(0, 3)

	var center := Vector2(640, 380)
	var dirs := [Vector2(0, -120), Vector2(120, 0), Vector2(0, 120), Vector2(-120, 0)]
	for d in range(4):
		var pad := ArrowPad.new(d)
		pad.position = center + dirs[d] - Vector2(70, 70)
		pad.size = Vector2(140, 140)
		add_child(pad)
		pads.append(pad)

	status_label = make_label("REMEMBER...", 36, Color(1.0, 0.9, 0.4))
	status_label.position = Vector2(0, 70)
	status_label.size = Vector2(1280, 50)
	add_child(status_label)

	_set_active(0)

func start() -> void:
	active = true
	step_timer = 0.0
	show_index = 0

func _process(delta: float) -> void:
	if not active or done:
		return
	step_timer += delta
	if phase == Phase.SHOW:
		if show_index < seq_len and step_timer >= show_interval:
			step_timer = 0.0
			show_index += 1
			if show_index < seq_len:
				_set_active(show_index)
		if show_index >= seq_len:
			phase = Phase.INPUT
			input_index = 0
			step_timer = 0.0
			status_label.text = "REPEAT!"
			_clear_active()
	elif phase == Phase.INPUT:
		pass

func _set_active(i: int) -> void:
	for pad in pads:
		pad.set_active(false)
	if i >= 0 and i < seq.size():
		pads[seq[i]].set_active(true)

func _clear_active() -> void:
	for pad in pads:
		pad.set_active(false)

func _input(event: InputEvent) -> void:
	if not active or done or phase != Phase.INPUT:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		var dir := -1
		match event.keycode:
			KEY_UP: dir = 0
			KEY_RIGHT: dir = 1
			KEY_DOWN: dir = 2
			KEY_LEFT: dir = 3
		if dir < 0:
			return
		if dir == seq[input_index]:
			pads[dir].set_active(true)
			input_index += 1
			if input_index >= seq_len:
				done = true
				report(true)
		else:
			done = true
			report(false)


class ArrowPad:
	extends Control

	var dir := 0
	var active := false
	var normal := Color(0.45, 0.45, 0.6)
	var lit := Color(1.0, 0.85, 0.2)

	func _init(d: int) -> void:
		dir = d

	func set_active(v: bool) -> void:
		active = v
		queue_redraw()

	func _draw() -> void:
		var c := lit if active else normal
		var cx := size.x / 2.0
		var cy := size.y / 2.0
		var r := 30.0
		var pts: PackedVector2Array
		match dir:
			0:
				pts = PackedVector2Array([Vector2(cx - r, cy), Vector2(cx + r, cy), Vector2(cx, cy - r - 14)])
			1:
				pts = PackedVector2Array([Vector2(cx, cy - r), Vector2(cx, cy + r), Vector2(cx + r + 14, cy)])
			2:
				pts = PackedVector2Array([Vector2(cx - r, cy), Vector2(cx + r, cy), Vector2(cx, cy + r + 14)])
			3:
				pts = PackedVector2Array([Vector2(cx, cy - r), Vector2(cx, cy + r), Vector2(cx - r - 14, cy)])
		draw_colored_polygon(pts, c)