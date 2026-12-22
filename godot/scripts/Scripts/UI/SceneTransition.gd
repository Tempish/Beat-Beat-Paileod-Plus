extends CanvasLayer

var busy: bool = false
var fade_rect: ColorRect

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	layer = 1000

	fade_rect = ColorRect.new()
	fade_rect.color = Color(0, 0, 0, 0)
	fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fade_rect.anchor_left = 0.0
	fade_rect.anchor_top = 0.0
	fade_rect.anchor_right = 1.0
	fade_rect.anchor_bottom = 1.0
	fade_rect.offset_left = 0.0
	fade_rect.offset_top = 0.0
	fade_rect.offset_right = 0.0
	fade_rect.offset_bottom = 0.0
	add_child(fade_rect)

func change_to_file(path: String, fade_time: float = 0.18) -> void :
	if busy:
		return
	busy = true

	var tween_in = create_tween()
	tween_in.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween_in.tween_property(fade_rect, "color:a", 1.0, fade_time)
	await tween_in.finished

	get_tree().change_scene_to_file(path)
	await get_tree().process_frame

	var tween_out = create_tween()
	tween_out.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween_out.tween_property(fade_rect, "color:a", 0.0, fade_time)
	await tween_out.finished

	busy = false

func change_to_packed(scene: PackedScene, fade_time: float = 0.18) -> void :
	if busy:
		return
	busy = true

	var tween_in = create_tween()
	tween_in.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween_in.tween_property(fade_rect, "color:a", 1.0, fade_time)
	await tween_in.finished

	get_tree().change_scene_to_packed(scene)
	await get_tree().process_frame

	var tween_out = create_tween()
	tween_out.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween_out.tween_property(fade_rect, "color:a", 0.0, fade_time)
	await tween_out.finished

	busy = false
