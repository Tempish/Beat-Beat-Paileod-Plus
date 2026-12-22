extends Control
class_name TouchRipple

var alpha_value: float = 0.28:
	set(value):
		alpha_value = value
		queue_redraw()

func _ready():
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	size = Vector2(64, 64)
	pivot_offset = size * 0.5
	scale = Vector2(0.65, 0.65)
	z_index = 4096

	var tween = create_tween().set_parallel()
	tween.tween_property(self, "scale", Vector2(1.35, 1.35), 0.18)\
	.set_trans(Tween.TRANS_SINE)\
	.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "alpha_value", 0.0, 0.18)\
	.set_trans(Tween.TRANS_SINE)\
	.set_ease(Tween.EASE_OUT)

	await tween.finished
	queue_free()

func _draw():
	draw_arc(size * 0.5, 12.0, 0.0, TAU, 32, Color(1, 1, 1, alpha_value), 2.0, true)
