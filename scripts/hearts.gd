class_name HeartsDisplay
extends Control

var max_lives := 3
var lives := 3

func _draw() -> void:
	var heart := PackedVector2Array([
		Vector2(20, 32), Vector2(4, 16), Vector2(4, 8),
		Vector2(12, 3), Vector2(20, 10), Vector2(28, 3),
		Vector2(36, 8), Vector2(36, 16),
	])
	for i in range(max_lives):
		var off := Vector2(i * 46.0, 0.0)
		var pts := PackedVector2Array()
		for p in heart:
			pts.append(p + off)
		var color := Color(1.0, 0.25, 0.35) if i < lives else Color(0.35, 0.35, 0.45)
		draw_colored_polygon(pts, color)