extends Minigame

var star_pos := Vector2(640, 180)
var star_speed := 0.0
var star: ColorRect
var catcher: ColorRect
var catcher_w := 150.0
var catcher_y := 640.0
var star_radius := 20.0

func _init() -> void:
	title = "CATCH!"
	instruction = "Catch the falling star with your mouse!"
	time_limit = 4.5

func _ready() -> void:
	star_speed = randf_range(240, 320)
	star_pos.x = randf_range(80, 1200)
	star_pos.y = 200.0

	star = ColorRect.new()
	star.color = Color(1.0, 0.85, 0.2)
	star.size = Vector2(star_radius * 2.0, star_radius * 2.0)
	add_child(star)

	catcher = ColorRect.new()
	catcher.color = Color(0.3, 0.6, 1.0)
	catcher.size = Vector2(catcher_w, 24)
	add_child(catcher)

	_update_positions()

func _process(delta: float) -> void:
	if not active:
		return
	star_pos.y += star_speed * delta
	var mx := get_local_mouse_position().x
	catcher.position.x = clampf(mx - catcher_w / 2.0, 0.0, 1280.0 - catcher_w)
	_update_positions()

	if star_pos.y + star_radius >= catcher_y and star_pos.y - star_radius <= catcher_y + 24.0:
		var sx := star_pos.x
		var cx := catcher.position.x
		if sx >= cx - star_radius and sx <= cx + catcher_w + star_radius:
			report(true)
			return
	if star_pos.y > 700.0:
		report(false)

func _update_positions() -> void:
	star.position = star_pos - Vector2(star_radius, star_radius)
	catcher.position.y = catcher_y