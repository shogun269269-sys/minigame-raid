extends Minigame

var target: ColorRect
var target_size := 56.0
var target_pos := Vector2.ZERO

func _init() -> void:
	title = "CLICK!"
	instruction = "Click the target!"
	time_limit = 4.0

func _ready() -> void:
	target = ColorRect.new()
	target.color = Color(1.0, 0.3, 0.2)
	target.size = Vector2(target_size, target_size)
	add_child(target)
	_place()

func _place() -> void:
	target_pos = Vector2(randf_range(80, 1200), randf_range(220, 620))
	target.position = target_pos - Vector2(target_size / 2.0, target_size / 2.0)

func _input(event: InputEvent) -> void:
	if not active:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_event := event as InputEventMouseButton
		var p: Vector2 = mouse_event.position
		var half := target_size / 2.0
		if p.x >= target_pos.x - half and p.x <= target_pos.x + half \
				and p.y >= target_pos.y - half and p.y <= target_pos.y + half:
			report(true)