extends Control

@export var song_folder: String = "res://Songs/"
@export var star_tex = preload("res://assets/gfx/star.png")

const SONG_INDEX_PATH: = "res://Songs/index.json"
const DEBUG_SMALL_MASK: = true

const SECRET_ICON_KEYS: = [
	"i0", "i0", "i1", "i2", "i3", "i0", "i0", 
	"i4", "i4", "i5", "i6", "i7", "i4", "i4", 
	"i8", "i8", "i9", "i10", "i9", "i8", "i8"
]

const SECRET_TEXTURES: = {
	"i0": preload("res://assets/gfx/secret/i0.png"), 
	"i1": preload("res://assets/gfx/secret/i1.png"), 
	"i2": preload("res://assets/gfx/secret/i2.png"), 
	"i3": preload("res://assets/gfx/secret/i3.png"), 
	"i4": preload("res://assets/gfx/secret/i4.png"), 
	"i5": preload("res://assets/gfx/secret/i5.png"), 
	"i6": preload("res://assets/gfx/secret/i6.png"), 
	"i7": preload("res://assets/gfx/secret/i7.png"), 
	"i8": preload("res://assets/gfx/secret/i8.png"), 
	"i9": preload("res://assets/gfx/secret/i9.png"), 
	"i10": preload("res://assets/gfx/secret/i10.png")
}

var playlist: Array[SongData] = []
var current_index: int = 0
var _bg_mask_textures: Array = []
var _cover_mask_textures: Array = []


var selector_covers: Array[TextureRect] = []
var selector_small_masks: Dictionary = {}

@onready var hbox = $UI / SongList
@onready var background = $Background
@onready var audio_player = $PreviewPlayer
@onready var current_cover = $UI / CurrentCover
@onready var stars_container = $UI / DifficultyStars
@onready var lock_mask_bg = $Background / LockMaskBG
@onready var lock_mask_cover = $UI / CurrentCover / LockMaskCover

func _ready():
	load_songs_from_index()

	playlist.sort_custom( func(a, b):
		var folder_a = a.resource_path.get_base_dir().get_file().trim_prefix("mv")
		var folder_b = b.resource_path.get_base_dir().get_file().trim_prefix("mv")
		return int(folder_a) < int(folder_b)
	)

	print("[SongSelect] músicas carregadas: ", playlist.size())

	create_items()

	lock_mask_bg.visible = false
	lock_mask_cover.visible = false

	for i in range(21):
		_bg_mask_textures.append(lock_mask_bg.get_child(i).texture)
		_cover_mask_textures.append(lock_mask_cover.get_child(i).texture)

	if Global.selected_song != null:
		var index = playlist.find(Global.selected_song)
		if index != -1:
			current_index = index

	update_ui()

func load_songs_from_index():
	if not FileAccess.file_exists(SONG_INDEX_PATH):
		push_error("[SongSelect] Arquivo de índice não encontrado: " + SONG_INDEX_PATH)
		load_songs_recursive(song_folder)
		return

	var file = FileAccess.open(SONG_INDEX_PATH, FileAccess.READ)
	if file == null:
		push_error("[SongSelect] Não foi possível abrir o índice.")
		load_songs_recursive(song_folder)
		return

	var content = file.get_as_text()
	file.close()

	var json = JSON.new()
	var error = json.parse(content)

	if error != OK:
		push_error("[SongSelect] Erro no JSON do índice: " + json.get_error_message())
		load_songs_recursive(song_folder)
		return

	var paths = json.get_data()
	if not paths is Array:
		push_error("[SongSelect] índice deve ser um Array JSON.")
		return

	for path in paths:
		if ResourceLoader.exists(path):
			var res = load(path)
			if res is SongData:
				playlist.append(res)
			else:
				push_warning("[SongSelect] Arquivo não é SongData: " + path)
		else:
			push_warning("[SongSelect] Arquivo não encontrado: " + path)

func load_songs_recursive(path: String):
	var dir = DirAccess.open(path)
	if dir == null:
		push_warning("[SongSelect] Não foi possível abrir a pasta: " + path)
		return

	dir.list_dir_begin()
	var file_name = dir.get_next()
	while file_name != "":
		if dir.current_is_dir():
			load_songs_recursive(path + file_name + "/")
		elif file_name.ends_with(".tres"):
			var res = load(path + file_name)
			if res is SongData:
				playlist.append(res)
		file_name = dir.get_next()

func _on_difficulty_changed(new_diff: int):
	Global.selected_difficulty = new_diff
	update_ui()

func create_items():
	for child in hbox.get_children():
		child.queue_free()

	selector_covers.clear()
	selector_small_masks.clear()

	for i in range(playlist.size()):
		var song = playlist[i]


		var cover = TextureRect.new()
		cover.texture = song.cover_image
		cover.custom_minimum_size = Vector2(104, 62)
		cover.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		cover.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		cover.position.x = i * (104 + 15)
		hbox.add_child(cover)
		selector_covers.append(cover)

		if song.is_secret:
			var progress = Global.get_secret_progress(i, playlist)
			var mask = _create_small_selector_mask(progress.grid, i)


			mask.position = cover.position
			hbox.add_child(mask)
			selector_small_masks[i] = mask

			if DEBUG_SMALL_MASK:
				printerr(
					"[SmallMask][CREATE] song_index=", i, 
					" | cover_pos=", cover.position, 
					" | mask_pos=", mask.position, 
					" | mask_size=", mask.size
				)

func _create_small_selector_mask(grid: Array, _song_index: int) -> Control:
	var mask = Control.new()
	mask.size = Vector2(104, 62)
	mask.custom_minimum_size = Vector2(104, 62)
	mask.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mask.z_index = 100

	var cell_w: = 104.0 / 7.0
	var cell_h: = 62.0 / 3.0

	var overlap: = 1.0

	for i in range(21):
		var piece = TextureRect.new()
		piece.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		piece.stretch_mode = TextureRect.STRETCH_SCALE
		piece.mouse_filter = Control.MOUSE_FILTER_IGNORE

		var col: = i % 7
		var row: = int(i / 7.0)

		piece.position = Vector2(col * cell_w, row * cell_h)
		piece.size = Vector2(cell_w + overlap, cell_h + overlap)

		if not grid[i]:
			var key = SECRET_ICON_KEYS[i]
			if SECRET_TEXTURES.has(key):
				piece.texture = SECRET_TEXTURES[key]

		mask.add_child(piece)

	return mask

func _on_btn_right_pressed():
	if playlist.is_empty():
		return

	var next = $UI / Buttons / BtnRight
	var tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(next, "scale", Vector2(0.9, 0.9), 0.05)
	tween.tween_property(next, "scale", Vector2(1.0, 1.0), 0.1)

	current_index = posmod(current_index + 1, playlist.size())
	update_ui()

func _on_btn_left_pressed():
	if playlist.is_empty():
		return

	var back = $UI / Buttons / BtnLeft
	var tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(back, "scale", Vector2(0.9, 0.9), 0.05)
	tween.tween_property(back, "scale", Vector2(1.0, 1.0), 0.1)

	current_index = posmod(current_index - 1, playlist.size())
	update_ui()

func update_ui():
	if playlist.is_empty():
		$UI / ScorePanel / SongTitle.text = "Sem músicas"
		$UI / ScorePanel / EasyScore.text = "-"
		$UI / ScorePanel / NormalScore.text = "-"
		$UI / ScorePanel / HardScore.text = "-"
		audio_player.stop()
		return

	var data = playlist[current_index]
	Global.selected_song = data

	if not data.is_secret or Global.can_play_song(current_index, playlist):
		$UI / ScorePanel / EasyScore.text = str(SaveData.get_easy_score(data.resource_path))
		$UI / ScorePanel / NormalScore.text = str(SaveData.get_normal_score(data.resource_path))
		$UI / ScorePanel / HardScore.text = str(SaveData.get_hard_score(data.resource_path))

	update_stars(data)
	update_secret_visual()
	scroll_to_current()

func update_secret_visual():
	if playlist.is_empty():
		return

	var song = playlist[current_index]

	if not song.is_secret:
		lock_mask_bg.visible = false
		lock_mask_cover.visible = false
		background.texture = song.background_image
		current_cover.texture = song.cover_image
		$UI / ScorePanel / SongTitle.text = song.title

		if song.preview_audio:
			audio_player.stop()
			audio_player.stream = song.preview_audio
			audio_player.play()

		_refresh_all_small_secret_overlays()
		return

	var progress = Global.get_secret_progress(current_index, playlist)

	background.texture = song.background_image
	current_cover.texture = song.cover_image
	lock_mask_bg.visible = true
	lock_mask_cover.visible = true


	for i in range(21):
		if progress.grid[i]:
			lock_mask_bg.get_child(i).texture = null
		else:
			lock_mask_bg.get_child(i).texture = _bg_mask_textures[i]


	for i in range(21):
		if progress.grid[i]:
			lock_mask_cover.get_child(i).texture = null
		else:
			lock_mask_cover.get_child(i).texture = _cover_mask_textures[i]

	_refresh_all_small_secret_overlays()

	if progress.unlocked:
		$UI / ScorePanel / SongTitle.text = song.title
		if song.preview_audio:
			audio_player.stop()
			audio_player.stream = song.preview_audio
			audio_player.play()
	else:
		$UI / ScorePanel / SongTitle.text = "???"
		$UI / ScorePanel / EasyScore.text = "?"
		$UI / ScorePanel / NormalScore.text = "?"
		$UI / ScorePanel / HardScore.text = "?"
		audio_player.stop()

func _refresh_all_small_secret_overlays():
	for song_index in selector_small_masks.keys():
		var mask = selector_small_masks[song_index]
		if not (mask is Control):
			continue

		var progress = Global.get_secret_progress(song_index, playlist)

		for i in range(min(21, mask.get_child_count())):
			var piece = mask.get_child(i)
			if piece is TextureRect:
				piece.visible = not progress.grid[i]

		if DEBUG_SMALL_MASK:
			var visible_count: = 0
			for i in range(mask.get_child_count()):
				var piece = mask.get_child(i)
				if piece is TextureRect and piece.visible:
					visible_count += 1

			printerr(
				"[SmallMask][REFRESH] song_index=", song_index, 
				" | mask_pos=", mask.position, 
				" | visible_pieces=", visible_count
			)

func is_current_song_playable() -> bool:
	if playlist.is_empty():
		return false
	return Global.can_play_song(current_index, playlist)

func update_stars(data: SongData):
	for child in stars_container.get_children():
		child.queue_free()

	if data.is_secret and not Global.can_play_song(current_index, playlist):
		return

	var star_count = 0
	var star_color = Color.WHITE

	match Global.selected_difficulty:
		0:
			star_count = data.easy_stars
			star_color = Color(0.18, 0.8, 0.44)
		1:
			star_count = data.normal_stars
			star_color = Color(0.12, 0.56, 1.0)
		2:
			star_count = data.hard_stars
			star_color = Color(0.9, 0.23, 0.13)

	var posicoes_x = [0, 33, 67, 100, 133, 166, 200, 233]
	var posicao_y = 5

	for i in range(star_count):
		if i >= posicoes_x.size():
			break
		var star = TextureRect.new()
		star.texture = star_tex
		star.custom_minimum_size = Vector2(31, 29)
		star.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		star.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		star.modulate = star_color
		stars_container.add_child(star)
		star.position.x = posicoes_x[i]
		star.position.y = posicao_y

func scroll_to_current(immediate: bool = false):
	if selector_covers.is_empty():
		return

	await get_tree().process_frame

	var view_center = hbox.size.x / 2.0
	var item = selector_covers[current_index]
	var item_center = item.position.x + 52.0
	var offset = view_center - item_center

	if immediate:
		for child in hbox.get_children():
			child.position.x += offset
	else:
		var tween = create_tween().set_parallel(true)
		for child in hbox.get_children():
			var target_x = child.position.x + offset
			tween.tween_property(child, "position:x", target_x, 0.4)\
			.set_trans(Tween.TRANS_SINE)\
			.set_ease(Tween.EASE_OUT)
