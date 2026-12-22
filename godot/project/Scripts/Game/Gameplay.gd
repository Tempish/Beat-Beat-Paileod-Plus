extends Control

var max_possible_score: int = 0

@onready var score_label = $HUD / ScoreLabel
@onready var song_label = $HUD / SongName
@onready var health_bar = $HUD / HealthBar
@onready var video = $VideoStreamPlayer
@onready var note_container = $NoteContainer
@onready var pause_menu = $PauseMenu

var song_progress_duration: float = 1.0
var progress_bg: ColorRect
var progress_fill: ColorRect

@export var enable_touch_feedback: bool = true

@onready var hud = $HUD
@onready var autoplay_overlay = $HUD / AutoplayLabel
@onready var btn_toggle_notes = $BtnToggleNotes

@onready var note_scene = preload("res://assets/Animations/Note.tscn")
@export var game_over_scene: PackedScene

var active_beatmap = []
var current_note_idx = 0
var current_score: int = 0
var combo: int = 0
var was_game_over: bool = false

var current_hp: int = 400
var max_hp: int = 400
const HP_PER_DOT: int = 20


const PERFECT_HEAL: int = 3
const GREAT_HEAL: int = 2
const GOOD_HEAL: int = 1
const BAD_DAMAGE: int = 20
const MISS_DAMAGE: int = 30

var stats_counter = {"perfect": 0, "great": 0, "good": 0, "bad": 0, "miss": 0}
var max_combo_reached = 0

var current_difficulty: String = "easy"
var current_song_resource: SongData

func _ready():
	add_to_group("gameplay_master")
	process_mode = PROCESS_MODE_ALWAYS

	if pause_menu:
		pause_menu.visible = false

	get_tree().set_quit_on_go_back(false)

	if not video.finished.is_connected(_on_video_finished):
		video.finished.connect(_on_video_finished)

	var song = Global.selected_song
	var diff = Global.selected_difficulty

	if song == null:
		get_tree().change_scene_to_file.call_deferred("res://Scenes/song_select.tscn")
		return

	current_song_resource = song
	match diff:
		0: current_difficulty = "easy"
		1: current_difficulty = "normal"
		2: current_difficulty = "hard"

	var path = ""
	match current_difficulty:
		"easy": path = song.beatmap_easy
		"normal": path = song.beatmap_normal
		"hard": path = song.beatmap_hard

	if song.video_file:
		video.stream = song.video_file

	if path != "" and path != null:
		active_beatmap = load_beatmap_from_xml(path)
		if active_beatmap.size() > 0:
			song_progress_duration = max(float(active_beatmap[active_beatmap.size() - 1].time) + 0.5, 1.0)

		max_possible_score = 0
		var check_combo = 0
		for note in active_beatmap:
			check_combo += 1
			var val = 200 if note.type == 1 else 50
			max_possible_score += (val * check_combo)


		var stars = BeatmapAnalyzer.calculate_stars(active_beatmap)
		match current_difficulty:
			"easy": current_song_resource.easy_stars = stars
			"normal": current_song_resource.normal_stars = stars
			"hard": current_song_resource.hard_stars = stars


		if not OS.has_feature("android"):
			ResourceSaver.save(current_song_resource, current_song_resource.resource_path)
			print("Estrelas salvas: ", stars)
		else:
			print("Estrelas calculadas (Android): ", stars)

	song_label.text = song.title

	current_hp = max_hp / 2
	if health_bar:
		health_bar.max_health = 20
		health_bar.current_health = 10
		health_bar.setup_bar()

	if Global.autoplay:
		autoplay_overlay.visible = true
		btn_toggle_notes.visible = true
		setup_autoplay_effects()
		if note_container is Control:
			note_container.mouse_filter = Control.MOUSE_FILTER_IGNORE
	else:
		autoplay_overlay.visible = false
		btn_toggle_notes.visible = false

	if not btn_toggle_notes.pressed.is_connected(_on_btn_toggle_notes_pressed):
		btn_toggle_notes.pressed.connect(_on_btn_toggle_notes_pressed)

	_setup_progress_line()
	update_ui()
	video.play()


func _notification(what):
	match what:

		NOTIFICATION_WM_GO_BACK_REQUEST:
			_toggle_pause(true)


		NOTIFICATION_WM_WINDOW_FOCUS_OUT:
			if not was_game_over:
				_toggle_pause(true)


		NOTIFICATION_APPLICATION_PAUSED:
			if not was_game_over:
				_toggle_pause(true)


		NOTIFICATION_APPLICATION_FOCUS_OUT:
			if not was_game_over:
				_toggle_pause(true)

func _toggle_pause(should_pause: bool):
	if was_game_over: return
	get_tree().paused = should_pause
	if pause_menu:
		pause_menu.visible = should_pause
	video.paused = should_pause
	if note_container:
		note_container.process_mode = PROCESS_MODE_DISABLED if should_pause else PROCESS_MODE_INHERIT

func _process(_delta):
	if was_game_over or get_tree().paused: return
	if video.is_playing():
		var current_time = video.stream_position
		_update_progress_line(current_time)
		while current_note_idx < active_beatmap.size():
			var note_data = active_beatmap[current_note_idx]
			if current_time >= (note_data.time - 0.5):
				spawn_note(note_data.pos, note_data.type, note_data.end_pos, note_data.time)
				current_note_idx += 1
			else:
				break

func spawn_note(grid_index: int, type: int, end_grid_index: int, note_time: float):
	var note_instance = note_scene.instantiate()
	note_container.add_child(note_instance)
	note_instance.global_position = calculate_grid_pos(grid_index)
	note_instance.target_time = note_time
	note_instance.note_id = grid_index
	if note_instance.has_method("setup"):
		note_instance.setup(type, end_grid_index)

func calculate_grid_pos(index: int) -> Vector2:
	var cell_size = 80.0 + 22.0
	var offset_x = (800.0 - (cell_size * 6)) / 2.0
	var offset_y = (480.0 - (cell_size * 4)) / 2.0
	var col = index % 6
	var row = int(float(index) / 6.0)
	return Vector2(
		offset_x + (col * cell_size) + (cell_size / 2.0), 
		offset_y + (row * cell_size) + (cell_size / 2.0)
	)

func load_beatmap_from_xml(path: String):
	if not FileAccess.file_exists(path):
		push_error("[Gameplay] Beatmap não encontrado: " + path)
		return []

	var file = FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("[Gameplay] Não foi possível abrir: " + path)
		return []

	var content = file.get_as_text()
	file.close()

	var parser = XMLParser.new()
	if parser.open_buffer(content.to_utf8_buffer()) != OK:
		push_error("[Gameplay] Erro ao parsear XML: " + path)
		return []

	var temp_beatmap = []
	var lianxians = []
	var global_offset = 0.0
	var dynamic_sequence_delay = 0.15

	while parser.read() == OK:
		if parser.get_node_type() != XMLParser.NODE_ELEMENT: continue
		var node_name = parser.get_node_name()
		if node_name == "beat":
			parser.read()
			var beat_val = float(parser.get_node_data())
			if beat_val > 0:
				dynamic_sequence_delay = (60.0 / beat_val) / 4.0
		if node_name == "delay":
			parser.read()
			global_offset = float(int(parser.get_node_data())) / 1000.0
		if node_name == "postion":
			var base_time = (float(int(parser.get_named_attribute_value_safe("id"))) / 1000.0) + global_offset
			var notes_in_block = 0
			while parser.read() == OK:
				var type = parser.get_node_type()
				var m_node = parser.get_node_name()
				if type == XMLParser.NODE_ELEMENT_END and m_node == "postion": break
				if type == XMLParser.NODE_ELEMENT and m_node.begins_with("m"):
					var is_move_type = parser.get_named_attribute_value_safe("id") == "1"
					parser.read()
					var grid_val = int(parser.get_node_data().strip_edges())
					if grid_val != -1:
						temp_beatmap.append({
							"time": base_time + (notes_in_block * dynamic_sequence_delay), 
							"pos": grid_val, 
							"type": 1 if is_move_type else 0, 
							"end_pos": -1
						})
						notes_in_block += 1
		if node_name == "lianxian":
			var l_data = {"l0": -1, "l1": -1}
			while parser.read() == OK:
				if parser.get_node_type() == XMLParser.NODE_ELEMENT_END and parser.get_node_name() == "lianxian": break
				if parser.get_node_type() == XMLParser.NODE_ELEMENT:
					var l_node = parser.get_node_name()
					parser.read()
					if l_node == "l0": l_data.l0 = int(parser.get_node_data())
					elif l_node == "l1": l_data.l1 = int(parser.get_node_data())
			lianxians.append(l_data)

	for lian in lianxians:
		for note in temp_beatmap:
			if note.type == 1 and note.pos == lian.l0 and note.end_pos == -1:
				note.end_pos = lian.l1
				break

	return temp_beatmap

func update_ui():
	if score_label: score_label.text = str(current_score)

func sync_health_bar():
	if health_bar and health_bar.has_method("set_health"):
		var visual_dots = clampi(int(float(current_hp) / float(HP_PER_DOT)), 0, 20)
		health_bar.set_health(visual_dots)

func add_score(rating: String, note_type: int = 0):
	if rating == "MISS":
		stats_counter.miss += 1
		combo = 0
		apply_damage(MISS_DAMAGE)
		update_ui()
		return

	if rating == "BAD":
		stats_counter.bad += 1
		combo = 0
		apply_damage(BAD_DAMAGE)
		update_ui()
		return

	combo += 1
	if combo > max_combo_reached:
		max_combo_reached = combo

	var base_val = 200 if note_type == 1 else 50
	var multiplier = 1.0

	match rating:
		"PERFECT":
			multiplier = 1.0
			stats_counter.perfect += 1
			apply_heal(PERFECT_HEAL)
		"GREAT":
			multiplier = 0.8
			stats_counter.great += 1
			apply_heal(GREAT_HEAL)
		"GOOD":
			multiplier = 0.6
			stats_counter.good += 1
			apply_heal(GOOD_HEAL)

	var points = int((base_val * combo) * multiplier)
	current_score = mini(current_score + points, 999999999)
	update_ui()

func apply_damage(amount: int):
	if was_game_over or Global.autoplay: return
	current_hp = maxi(current_hp - amount, 0)
	sync_health_bar()
	if current_hp <= 0:
		trigger_game_over()

func apply_heal(amount: int):
	if was_game_over: return
	current_hp = mini(current_hp + amount, max_hp)
	sync_health_bar()

func _on_btn_toggle_notes_pressed():
	note_container.visible = !note_container.visible
	hud.visible = note_container.visible

func setup_autoplay_effects():
	if autoplay_overlay:
		var tween = create_tween().set_loops()
		tween.tween_property(autoplay_overlay, "modulate:a", 0.2, 1.2).set_trans(Tween.TRANS_SINE)
		tween.tween_property(autoplay_overlay, "modulate:a", 0.8, 1.2).set_trans(Tween.TRANS_SINE)

func trigger_game_over():
	if was_game_over: return
	was_game_over = true
	video.stop()
	go_to_game_over(false)

func _on_video_finished():
	if not was_game_over: go_to_game_over(true)

func go_to_game_over(has_won: bool):
	var accuracy = 0.0
	if max_possible_score > 0:
		accuracy = clampf(float(current_score) / float(max_possible_score), 0.0, 1.0)

	Global.new_record = false
	Global.last_unlocked_cell = -1

	if has_won and not Global.autoplay and current_song_resource:
		var diff_string = ["easy", "normal", "hard"][Global.selected_difficulty]


		var old_score = SaveData.get_score(
			current_song_resource.resource_path, diff_string
		)

		var is_new_record = SaveData.set_score(
			current_song_resource.resource_path, 
			diff_string, 
			current_score
		)

		if is_new_record:
			Global.new_record = true
			if old_score == 0:
				Global.last_unlocked_cell = _find_unlocked_cell()
				print("[Unlock] Nova célula desbloqueada: ", Global.last_unlocked_cell)
			else:
				print("[Unlock] Novo recorde mas não é primeira vez, old_score=", old_score)
		else:
			print("[Unlock] Não é novo recorde")

	Global.last_game_won = has_won
	Global.last_score = current_score
	Global.last_stats = {
		"perfect": stats_counter.perfect, 
		"great": stats_counter.great, 
		"good": stats_counter.good, 
		"bad": stats_counter.bad, 
		"miss": stats_counter.miss, 
		"max_combo": max_combo_reached, 
		"score": current_score, 
		"accuracy": accuracy
	}

	get_tree().paused = false
	if game_over_scene:
		get_tree().change_scene_to_packed(game_over_scene)
	else:
		get_tree().change_scene_to_file("res://Scenes/song_select.tscn")

func _find_unlocked_cell() -> int:
	var playlist_check: Array[SongData] = []
	_load_songs_for_check("res://Songs/", playlist_check)

	playlist_check.sort_custom( func(a, b):
		var fa = a.resource_path.get_base_dir().get_file().trim_prefix("mv")
		var fb = b.resource_path.get_base_dir().get_file().trim_prefix("mv")
		return int(fa) < int(fb)
	)

	var my_index = -1
	for i in range(playlist_check.size()):
		if playlist_check[i].resource_path == current_song_resource.resource_path:
			my_index = i
			break

	if my_index == -1:
		return -1

	var secret_index = -1
	for i in range(my_index + 1, playlist_check.size()):
		if playlist_check[i].is_secret:
			secret_index = i
			break

	if secret_index == -1:
		return -1

	var group = Global.get_group_for_secret(secret_index, playlist_check)
	var col = -1
	for c in range(group.size()):
		if group[c].resource_path == current_song_resource.resource_path:
			col = c
			break

	if col == -1:
		return -1

	match Global.selected_difficulty:
		0: return col
		1: return col + 7
		2: return col + 14

	return -1

func _load_songs_for_check(path: String, list: Array):

	if OS.has_feature("android"):
		var index_path = "res://Songs/index.json"
		if FileAccess.file_exists(index_path):
			var file = FileAccess.open(index_path, FileAccess.READ)
			if file:
				var json = JSON.new()
				if json.parse(file.get_as_text()) == OK:
					var paths = json.get_data()
					if paths is Array:
						for p in paths:
							if ResourceLoader.exists(p):
								var res = load(p)
								if res is SongData:
									list.append(res)
				file.close()
		return


	var dir = DirAccess.open(path)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				_load_songs_for_check(path + file_name + "/", list)
			elif file_name.ends_with(".tres"):
				var res = load(path + file_name)
				if res is SongData:
					list.append(res)
			file_name = dir.get_next()

func _on_continue_pressed() -> void :
	_toggle_pause(false)

func _on_exit_pressed() -> void :
	get_tree().paused = false
	if video: video.stop()
	get_tree().change_scene_to_file("res://Scenes/song_select.tscn")

func _setup_progress_line():
	if progress_bg != null:
		return

	var viewport_size: Vector2 = get_viewport_rect().size
	var line_width: float = max(viewport_size.x - 40.0, 100.0)

	progress_bg = ColorRect.new()
	progress_bg.color = Color(1, 1, 1, 0.08)
	progress_bg.position = Vector2(20, viewport_size.y - 11)
	progress_bg.size = Vector2(line_width, 3)
	progress_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud.add_child(progress_bg)

	progress_fill = ColorRect.new()
	progress_fill.color = Color(1, 1, 1, 0.65)
	progress_fill.position = progress_bg.position
	progress_fill.size = Vector2(0, 3)
	progress_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud.add_child(progress_fill)


func _update_progress_line(current_time: float):
	if progress_bg == null or progress_fill == null:
		return

	var ratio: float = clampf(current_time / song_progress_duration, 0.0, 1.0)
	progress_fill.size.x = progress_bg.size.x * ratio
	progress_fill.size.y = progress_bg.size.y


func _unhandled_input(event):

	if not enable_touch_feedback:
		return
	if was_game_over or Global.autoplay:
		return

	if event is InputEventScreenTouch and event.pressed:
		_spawn_touch_ripple(event.position)
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_spawn_touch_ripple(event.position)


func _spawn_touch_ripple(pos: Vector2):
	var ripple: = TouchRipple.new()
	add_child(ripple)
	ripple.position = pos - Vector2(32, 32)
