extends Control

@export var dot_pixel_size: Vector2 = Vector2(20, 20)
@export var first_dot_pos: Vector2 = Vector2(5, 8)
@export var dot_spacing: float = 8.6
@export var dot_rotation: float = -0.14

var max_health: int = 20
var current_health: int = 10:
	set(v):
		current_health = v
		update_colors()

var blood_tex = preload("res://assets/gfx/blood.png")

func _ready():
	setup_bar()

func setup_bar():
	for child in get_children():
		child.free()

	for i in range(max_health):
		var dot = TextureRect.new()
		dot.texture = blood_tex
		dot.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		dot.stretch_mode = TextureRect.STRETCH_SCALE
		dot.size = dot_pixel_size
		dot.position.x = first_dot_pos.x + (i * dot_spacing)
		dot.position.y = first_dot_pos.y
		dot.rotation = dot_rotation
		add_child(dot)

	update_colors()

func update_colors():
	var dots = get_children()
	for i in range(dots.size()):
		if i < current_health:
			dots[i].visible = true

			var t: float = float(i) / float(max(max_health - 1, 1))
			dots[i].modulate = _get_health_color(t)
		else:
			dots[i].visible = false

func _get_health_color(t: float) -> Color:







	if t < 0.33:

		var local_t: float = t / 0.33
		return Color(1.0, local_t * 0.5, 0.0)
	elif t < 0.66:

		var local_t: float = (t - 0.33) / 0.33
		return Color(1.0, 0.5 + (local_t * 0.5), 0.0)
	else:

		var local_t: float = (t - 0.66) / 0.34
		return Color(1.0 - local_t, 0.8 + (local_t * 0.2), 0.0)

func set_health(value: int):
	current_health = clamp(value, 0, max_health)
