extends Control

enum Difficulty{EASY, NORMAL, HARD}

@onready var diff_button = $DifficultyToggle
@onready var skin_menu = get_node("../../SelectSkin")
@onready var btn_skin = $BtnSkin
@onready var autoplay_menu = $AutoPlay
@onready var autoplay_check = $AutoPlay / CheckIcon


@onready var skin_previews = {
	"glass": $BtnSkin / glass, 
	"wood": $BtnSkin / wood, 
	"metal": $BtnSkin / metal, 
	"white": $BtnSkin / white, 
	"gold": $BtnSkin / gold
}

@export var easy_tex = preload("res://assets/gfx/easy.png")
@export var normal_tex = preload("res://assets/gfx/normal.png")
@export var hard_tex = preload("res://assets/gfx/hard.png")

var current_difficulty: Difficulty = Difficulty.EASY
var autoplay_enabled: bool = false

func _ready():
	current_difficulty = Global.selected_difficulty as Difficulty
	autoplay_enabled = Global.autoplay

	if not diff_button.pressed.is_connected(_on_diff_button_pressed):
		diff_button.pressed.connect(_on_diff_button_pressed)

	autoplay_menu.gui_input.connect(_on_autoplay_menu_gui_input)

	if skin_menu:
		if not skin_menu.skin_changed.is_connected(update_skin_thumbnail):
			skin_menu.skin_changed.connect(update_skin_thumbnail)
		skin_menu.hide()

	if not $BtnSkin.pressed.is_connected(_on_btn_skin_pressed):
		$BtnSkin.pressed.connect(_on_btn_skin_pressed)

	update_autoplay_visual(autoplay_enabled)
	update_button_visual()


	update_skin_thumbnail(Global.selected_skin.to_lower())

func _on_diff_button_pressed():
	current_difficulty = (current_difficulty + 1) % 3 as Difficulty
	Global.selected_difficulty = current_difficulty
	update_button_visual()
	var main_node = get_tree().current_scene
	if main_node and main_node.has_method("update_ui"):
		main_node.update_ui()

func update_button_visual():
	match current_difficulty:
		Difficulty.EASY: diff_button.texture_normal = easy_tex
		Difficulty.NORMAL: diff_button.texture_normal = normal_tex
		Difficulty.HARD: diff_button.texture_normal = hard_tex

func _on_btn_skin_pressed():
	if skin_menu:
		skin_menu.show()


func update_skin_thumbnail(skin_name: String):
	var normalized = skin_name.to_lower()

	for key in skin_previews.keys():
		var preview_node = skin_previews[key]
		if preview_node:
			preview_node.visible = (key == normalized)

func _on_btn_start_pressed() -> void :
	var main_node = get_tree().current_scene
	var btn = $BtnStart

	if main_node.has_method("is_current_song_playable") and not main_node.is_current_song_playable():
		var original_x = btn.position.x
		var shake_tween = create_tween()
		shake_tween.tween_property(btn, "position:x", original_x + 10, 0.04)
		shake_tween.tween_property(btn, "position:x", original_x - 10, 0.04)
		shake_tween.tween_property(btn, "position:x", original_x + 5, 0.04)
		shake_tween.tween_property(btn, "position:x", original_x, 0.04)
		return

	var press_tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	press_tween.tween_property(btn, "scale", Vector2(0.9, 0.9), 0.05)
	press_tween.tween_property(btn, "scale", Vector2(1.0, 1.0), 0.1)
	await press_tween.finished

	if "playlist" in main_node and "current_index" in main_node:
		Global.selected_song = main_node.playlist[main_node.current_index]

	Global.selected_difficulty = current_difficulty

	if skin_menu and skin_menu.has_method("get_selected_skin"):
		var new_skin = skin_menu.get_selected_skin()
		Global.selected_skin = new_skin
		SaveData.set_skin(new_skin)

	Global.start_game()

func _on_autoplay_menu_gui_input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		autoplay_enabled = !autoplay_enabled
		update_autoplay_visual(autoplay_enabled)

func update_autoplay_visual(enabled: bool):
	Global.autoplay = enabled
	autoplay_check.visible = enabled
	SaveData.set_autoplay(enabled)

	if enabled:
		var ajuste_x = 100
		var ajuste_y = 0
		autoplay_check.position = Vector2(ajuste_x, ajuste_y)
