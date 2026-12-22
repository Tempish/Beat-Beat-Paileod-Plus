extends Node







const SAVE_PATH: = "user://save.json"


var _data: = {
	"scores": {}, 
	"settings": {
		"skin": "Glass", 
		"autoplay": false
	}
}





func _ready():
	load_save()





func save():
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_error("[SaveData] Não foi possível abrir o arquivo para escrita: " + SAVE_PATH)
		return

	var json_string = JSON.stringify(_data, "\t")
	file.store_string(json_string)
	file.close()

func load_save():
	if not FileAccess.file_exists(SAVE_PATH):
		print("[SaveData] Nenhum save encontrado. Iniciando com dados vazios.")
		save()
		return

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		push_error("[SaveData] Não foi possível abrir o arquivo para leitura.")
		return

	var content = file.get_as_text()
	file.close()

	var json = JSON.new()
	var error = json.parse(content)

	if error != OK:
		push_error("[SaveData] Erro ao parsear JSON: " + json.get_error_message())

		save()
		return

	var loaded = json.get_data()
	if loaded is Dictionary:

		if loaded.has("scores"):
			_data["scores"] = loaded["scores"]
		if loaded.has("settings"):

			for key in loaded["settings"]:
				_data["settings"][key] = loaded["settings"][key]

	print("[SaveData] Save carregado com sucesso.")






func _score_key(resource_path: String, difficulty: String) -> String:

	var folder = resource_path.get_base_dir().get_file()
	return folder + "_" + difficulty

func get_score(resource_path: String, difficulty: String) -> int:
	var key = _score_key(resource_path, difficulty)
	if _data["scores"].has(key):
		return int(_data["scores"][key])
	return 0

func set_score(resource_path: String, difficulty: String, score: int) -> bool:
	var key = _score_key(resource_path, difficulty)
	var old = get_score(resource_path, difficulty)

	if score > old:
		_data["scores"][key] = score
		save()
		return true

	return false

func get_easy_score(resource_path: String) -> int:
	return get_score(resource_path, "easy")

func get_normal_score(resource_path: String) -> int:
	return get_score(resource_path, "normal")

func get_hard_score(resource_path: String) -> int:
	return get_score(resource_path, "hard")





func get_skin() -> String:
	return str(_data["settings"].get("skin", "Glass"))

func set_skin(skin_name: String):
	_data["settings"]["skin"] = skin_name
	save()

func get_autoplay() -> bool:
	return bool(_data["settings"].get("autoplay", false))

func set_autoplay(value: bool):
	_data["settings"]["autoplay"] = value
	save()
