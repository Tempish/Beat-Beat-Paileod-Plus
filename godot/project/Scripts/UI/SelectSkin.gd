extends Control

@onready var skins_image = $SkinsImage
@onready var check_icon = $CheckIcon

signal skin_changed(new_skin_name)


var skin_names = ["glass", "wood", "metal", "white", "gold"]
var current_skin = "glass"


func _ready():
	skins_image.mouse_filter = Control.MOUSE_FILTER_STOP
	skins_image.gui_input.connect(_on_skins_image_gui_input)



	var saved_index = skin_names.find(Global.selected_skin.to_lower())

	if saved_index == -1:
		saved_index = 0


	call_deferred("select_skin_by_index", saved_index, false)

func _on_skins_image_gui_input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var section_width = skins_image.size.x / 5
		var index = int(event.position.x / section_width)
		index = clamp(index, 0, 4)
		select_skin_by_index(index, true)

func select_skin_by_index(index: int, close_menu: bool):
	current_skin = skin_names[index]


	if not is_inside_tree(): return
	await get_tree().process_frame

	var posicoes_x = [72, 188, 305, 420, 537]
	var target_x = skins_image.global_position.x + posicoes_x[index]
	var target_y = skins_image.global_position.y + skins_image.size.y - 45

	check_icon.global_position = Vector2(target_x, target_y)


	skin_changed.emit(current_skin)

	if close_menu:
		await get_tree().create_timer(0.15).timeout
		self.hide()

func get_selected_skin():
	return current_skin
