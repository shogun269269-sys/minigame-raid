extends Minigame

enum Phase { RED, GREEN }

var phase := Phase.RED
var flash: ColorRect
var status_label: Label
var green_at := 0.0
var elapsed := 0.0
var window_time := 0.9
var done := false

func _init() -> void:
	title = "WAIT!"
	instruction = "Wait for GREEN, then press!"
	time_limit = 8.0

func _ready() -> void:
	green_at = randf_range(1.2, 2.2)

	flash = ColorRect.new()
	flash.color = Color(0.75, 0.05, 0.05)
	flash.position = Vector2(240, 180)
	flash.size = Vector2(800, 320)
	add_child(flash)

	status_label = make_label("WAIT...", 72, Color.WHITE)
	status_label.position = Vector2(0, 180)
	status_label.size = Vector2(1280, 320)
	add_child(status_label)

func _process(delta: float) -> void:
	if not active or done:
		return
	elapsed += delta
	if phase == Phase.RED and elapsed >= green_at:
		phase = Phase.GREEN
		flash.color = Color(0.05, 0.75, 0.2)
		status_label.text = "NOW!"
		elapsed = 0.0
	elif phase == Phase.GREEN and elapsed >= window_time:
		done = true
		report(false)

func _input(event: InputEvent) -> void:
	if not active or done:
		return
	var pressed := false
	if event is InputEventMouseButton and event.pressed:
		pressed = true
	elif event is InputEventKey and event.pressed and not event.echo:
		pressed = true
	if not pressed:
		return
	done = true
	report(phase == Phase.GREEN)