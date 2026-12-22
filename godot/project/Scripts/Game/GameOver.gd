extends Control


@onready var background = $Background
@onready var sfx = $sfx
@onready var rank_tex = $WinPanel / Level


@onready var win_panel = $WinPanel
@onready var miku_happy = $WinPanel / Miku_Happy
@onready var new_score = $WinPanel / GameOverInfo / ScoreLabel / HBoxContainer / V / newscore


@onready var lose_panel = $LosePanel
@onready var miku_cry = $LosePanel / mikucry

var sound_win = preload("res://assets/mfx/laugh.mp3")
var sound_lose = preload("res://assets/mfx/e.mp3")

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

const RANK_TEXTURES: = {
	"SS": preload("res://assets/gfx/evaluateSS.png"), 
	"S": preload("res://assets/gfx/evaluateS.png"), 
	"A": preload("res://assets/gfx/evaluateA.png"), 
	"B": preload("res://assets/gfx/evaluateB.png"), 
	"C": preload("res://assets/gfx/evaluateC.png"), 
	"D": preload("res://assets/gfx/evaluateD.png"), 
	"E": preload("res://assets/gfx/evaluateE.png"), 
	"F": preload("res://assets/gfx/evaluateF.png"), 
}


func _ready():
	win_panel.visible = false
	lose_panel.visible = false
	miku_happy.visible = false

	if Global.selected_song and Global.selected_song.background_image:
		background.texture = Global.selected_song.background_image


	if Global.last_game_won:
		show_win()
	else:
		show_lose()


	if Global.last_game_won and Global.last_unlocked_cell >= 0:
		print("[GameOver] Tocando animação de unlock, cell=", Global.last_unlocked_cell)
		play_unlock_animation(Global.last_unlocked_cell)
	else:
		print("[GameOver] Sem animação. won=", Global.last_game_won, " cell=", Global.last_unlocked_cell)

func show_win():
	win_panel.visible = true
	miku_happy.visible = true
	miku_happy.play("default")
	sfx.stream = sound_win
	sfx.play()

	var s = Global.last_stats

	if new_score:
		new_score.visible = Global.new_record

		if Global.new_record:
			var tween = create_tween().set_loops()
			tween.tween_property(new_score, "modulate:a", 0.3, 0.4).set_trans(Tween.TRANS_SINE)
			tween.tween_property(new_score, "modulate:a", 1.0, 0.4).set_trans(Tween.TRANS_SINE)

	$WinPanel / GameOverInfo / ScoreLabel / perfect.text = str(s.perfect)
	$WinPanel / GameOverInfo / ScoreLabel / great.text = str(s.great)
	$WinPanel / GameOverInfo / ScoreLabel / good.text = str(s.good)
	$WinPanel / GameOverInfo / ScoreLabel / bad.text = str(s.bad)
	$WinPanel / GameOverInfo / ScoreLabel / miss.text = str(s.miss)
	$WinPanel / GameOverInfo / ScoreLabel / maxcombo.text = str(s.max_combo)
	$WinPanel / GameOverInfo / ScoreLabel / HBoxContainer / score.text = str(s.score)

	setup_rank(s)

func show_lose():
	lose_panel.visible = true
	miku_happy.visible = false
	if miku_cry:
		miku_cry.play("default")

	sfx.stream = sound_lose
	sfx.play()

	var s = Global.last_stats

	var info_path = "LosePanel/GameOverInfo/ScoreLabel/"
	get_node(info_path + "perfect").text = str(s.perfect)
	get_node(info_path + "great").text = str(s.great)
	get_node(info_path + "good").text = str(s.good)
	get_node(info_path + "bad").text = str(s.bad)
	get_node(info_path + "miss").text = str(s.miss)
	get_node(info_path + "maxcombo").text = str(s.max_combo)

	var score_label = get_node(info_path + "HBoxContainer/score")
	score_label.text = str(s.score)
	score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	score_label.grow_horizontal = Control.GROW_DIRECTION_BEGIN

	setup_rank(s)








func setup_rank(stats: Dictionary):
	print("[Rank] perfect=", stats.perfect, " great=", stats.great, " good=", stats.good, " bad=", stats.bad, " miss=", stats.miss)

	var rank_letter = "F"

	if not Global.last_game_won:
		rank_letter = "F"
	else:
		var total_notes = stats.perfect + stats.great + stats.good + stats.bad + stats.miss

		if total_notes <= 0:
			rank_letter = "F"
		else:
			if stats.perfect == total_notes and stats.great == 0 and stats.good == 0 and stats.bad == 0 and stats.miss == 0:
				rank_letter = "SS"
			elif stats.good == 0 and stats.bad == 0 and stats.miss == 0:
				rank_letter = "S"
			else:
				var errors = stats.bad + stats.miss
				var error_ratio = float(errors) / float(total_notes)
				var weak_hits = stats.good
				var weak_ratio = float(weak_hits) / float(total_notes)

				if errors == 0:
					if weak_ratio <= 0.1:
						rank_letter = "A"
					elif weak_ratio <= 0.3:
						rank_letter = "B"
					else:
						rank_letter = "C"
				elif error_ratio <= 0.05:
					rank_letter = "A"
				elif error_ratio <= 0.15:
					rank_letter = "B"
				elif error_ratio <= 0.3:
					rank_letter = "C"
				elif error_ratio <= 0.5:
					rank_letter = "D"
				else:
					rank_letter = "E"

	print("[Rank] Resultado: ", rank_letter)


	if RANK_TEXTURES.has(rank_letter):
		rank_tex.texture = RANK_TEXTURES[rank_letter]
	else:
		print("[Rank] Textura não encontrada para: ", rank_letter)



func _on_retry_pressed():
	get_tree().change_scene_to_file("res://Scenes/Gameplay.tscn")

func _on_exit_pressed():
	get_tree().change_scene_to_file("res://Scenes/song_select.tscn")




func play_unlock_animation(cell: int):
	print("[Unlock] Iniciando animação para célula ", cell)

	var icon_keys = [
		"i0", "i0", "i1", "i2", "i3", "i0", "i0", 
		"i4", "i4", "i5", "i6", "i7", "i4", "i4", 
		"i8", "i8", "i9", "i10", "i9", "i8", "i8"
	]

	var playlist: Array[SongData] = []
	_load_songs("res://Songs/", playlist)
	playlist.sort_custom( func(a, b):
		var fa = a.resource_path.get_base_dir().get_file().trim_prefix("mv")
		var fb = b.resource_path.get_base_dir().get_file().trim_prefix("mv")
		return int(fa) < int(fb)
	)

	var my_index = -1
	for i in range(playlist.size()):
		if playlist[i].resource_path == Global.selected_song.resource_path:
			my_index = i
			break

	var secret_song: SongData = null
	for i in range(my_index + 1, playlist.size()):
		if playlist[i].is_secret:
			secret_song = playlist[i]
			break

	if secret_song == null or secret_song.cover_image == null:
		print("[Unlock] Sem música secreta ou sem cover, cancelando")
		return

	var secret_index = playlist.find(secret_song)
	var current_progress = Global.get_secret_progress(secret_index, playlist)


	var screen_size = get_viewport_rect().size


	var cover_tex = secret_song.cover_image
	var cover_ratio = float(cover_tex.get_width()) / float(cover_tex.get_height())


	var target_w = screen_size.x * 0.5
	var target_h = target_w / cover_ratio
	var cover_size = Vector2(target_w, target_h)
	var cover_pos = (screen_size - cover_size) / 2.0

	print("[Unlock] screen=", screen_size, " cover_size=", cover_size, " cover_pos=", cover_pos)


	var container = Control.new()
	container.name = "UnlockAnimation"
	container.size = cover_size
	container.custom_minimum_size = cover_size
	container.position = cover_pos
	container.z_index = 4096
	container.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(container)
	move_child(container, get_child_count() - 1)


	var dimmer = ColorRect.new()
	dimmer.size = screen_size
	dimmer.position = - cover_pos
	dimmer.color = Color(0, 0, 0, 0.7)
	dimmer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	container.add_child(dimmer)


	var cover = TextureRect.new()
	cover.texture = secret_song.cover_image
	cover.position = Vector2.ZERO
	cover.size = cover_size
	cover.custom_minimum_size = cover_size
	cover.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	cover.stretch_mode = TextureRect.STRETCH_SCALE
	cover.mouse_filter = Control.MOUSE_FILTER_IGNORE
	container.add_child(cover)


	var mask = Control.new()
	mask.position = Vector2.ZERO
	mask.size = cover_size
	mask.custom_minimum_size = cover_size
	mask.mouse_filter = Control.MOUSE_FILTER_IGNORE
	container.add_child(mask)

	var cell_w: float = cover_size.x / 7.0
	var cell_h: float = cover_size.y / 3.0
	var overlap: float = 1.0

	var the_unlocked_piece: TextureRect = null

	for i in range(21):
		var col = i % 7
		var row = int(i / 7.0)

		var piece = TextureRect.new()
		piece.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		piece.stretch_mode = TextureRect.STRETCH_SCALE
		piece.mouse_filter = Control.MOUSE_FILTER_IGNORE
		piece.position = Vector2(col * cell_w, row * cell_h)
		piece.size = Vector2(cell_w + overlap, cell_h + overlap)

		var should_show = false
		if i == cell:
			should_show = true
		elif not current_progress.grid[i]:
			should_show = true

		if should_show:
			var key = icon_keys[i]
			if SECRET_TEXTURES.has(key):
				piece.texture = SECRET_TEXTURES[key]

			if i == cell:
				the_unlocked_piece = piece

		mask.add_child(piece)


	container.modulate.a = 0.0

	await get_tree().create_timer(1.0).timeout

	print("[Unlock] Fade in")
	var tween_in = create_tween()
	tween_in.tween_property(container, "modulate:a", 1.0, 0.5)
	await tween_in.finished

	await get_tree().create_timer(1.0).timeout

	if the_unlocked_piece:
		print("[Unlock] Fazendo fragmento ", cell, " sumir")
		var tween_fade = create_tween()
		tween_fade.tween_property(the_unlocked_piece, "modulate:a", 0.0, 1.5)\
		.set_trans(Tween.TRANS_SINE)
		await tween_fade.finished

	await get_tree().create_timer(1.5).timeout

	print("[Unlock] Fade out geral")
	var tween_out = create_tween()
	tween_out.tween_property(container, "modulate:a", 0.0, 0.5)
	await tween_out.finished

	container.queue_free()
	Global.last_unlocked_cell = -1
	print("[Unlock] Animação finalizada")

func _load_songs(_path: String, list: Array):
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

	var dir = DirAccess.open(_path)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				_load_songs(_path + file_name + "/", list)
			elif file_name.ends_with(".tres"):
				var res = load(_path + file_name)
				if res is SongData:
					list.append(res)
			file_name = dir.get_next()
