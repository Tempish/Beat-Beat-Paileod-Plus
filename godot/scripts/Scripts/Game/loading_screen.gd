extends Control

@onready var loading = $Loading

var scene_path: String
var progress: = []

func _ready():
	scene_path = Global.scene_to_load


	loading.modulate.a = 0.0


	start_blink()


	ResourceLoader.load_threaded_request(scene_path)

func start_blink():
	var tween = create_tween().set_loops()
	tween.tween_property(loading, "modulate:a", 1.0, 0.6).set_trans(Tween.TRANS_SINE)
	tween.tween_property(loading, "modulate:a", 0.2, 0.6).set_trans(Tween.TRANS_SINE)

func _process(_delta):
	var status = ResourceLoader.load_threaded_get_status(scene_path, progress)

	if status == ResourceLoader.THREAD_LOAD_LOADED:
		var new_scene = ResourceLoader.load_threaded_get(scene_path)
		get_tree().change_scene_to_packed(new_scene)
	elif status == ResourceLoader.THREAD_LOAD_FAILED:
		print("Erro ao carregar a cena!")
