extends Node

var selected_song: SongData = null
var selected_difficulty: int = 0
var selected_skin: String = "Glass"
var autoplay: bool = false
var new_record: bool = false

var last_score: int = 0
var last_game_won: bool = false

var last_unlocked_cell: int = -1

var last_stats = {
	"perfect": 0, "great": 0, "good": 0, 
	"bad": 0, "miss": 0, "max_combo": 0, "score": 0, 
	"accuracy": 0.0
}

var scene_to_load: String = "res://Scenes/Gameplay.tscn"

const TUTORIAL_INDEX: = 0
const SECRET_GROUP_SIZE: = 7

func start_game():
	get_tree().change_scene_to_file("res://Scenes/loading_screen.tscn")

func _ready():
	_ensure_song_folder()


	selected_skin = SaveData.get_skin()
	autoplay = SaveData.get_autoplay()

func _ensure_song_folder():
	var dir: = DirAccess.open("user://")
	if dir == null:
		push_error("Não foi possível abrir user://")
		return
	var err: = dir.make_dir_recursive("Songs")
	if err != OK and err != ERR_ALREADY_EXISTS:
		push_error("Could not create Songs dir in user:// | err = %s" % err)
	else:
		print("[Global] Pasta pronta em: ", ProjectSettings.globalize_path("user://Songs"))





func get_group_for_secret(secret_index: int, playlist: Array) -> Array:
	var group: Array = []

	if playlist.is_empty():
		return group

	for i in range(secret_index - 1, TUTORIAL_INDEX, -1):
		if i < 0 or i >= playlist.size():
			continue
		if playlist[i].is_secret:
			continue
		group.append(playlist[i])
		if group.size() >= SECRET_GROUP_SIZE:
			break

	group.reverse()
	return group

func get_secret_grid(secret_index: int, playlist: Array) -> Array:
	var group = get_group_for_secret(secret_index, playlist)

	var grid: Array = []
	grid.resize(21)
	grid.fill(false)

	for col in range(min(group.size(), 7)):
		var song = group[col]

		grid[col] = SaveData.get_easy_score(song.resource_path) > 0
		grid[col + 7] = SaveData.get_normal_score(song.resource_path) > 0
		grid[col + 14] = SaveData.get_hard_score(song.resource_path) > 0

	return grid

func get_secret_progress(secret_index: int, playlist: Array) -> Dictionary:
	var grid = get_secret_grid(secret_index, playlist)
	var filled: = 0

	for cell in grid:
		if cell:
			filled += 1

	return {
		"grid": grid, 
		"filled": filled, 
		"total": 21, 
		"unlocked": filled >= 21
	}

func can_play_song(song_index: int, playlist: Array) -> bool:
	if playlist.is_empty():
		return false
	if song_index < 0 or song_index >= playlist.size():
		return false
	if not playlist[song_index].is_secret:
		return true
	return get_secret_progress(song_index, playlist).unlocked
