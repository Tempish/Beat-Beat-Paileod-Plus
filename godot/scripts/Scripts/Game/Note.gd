extends Node2D


@onready var area_normal = $Area2D
@onready var skins_container = {
	"Glass": $Area2D / GlassSkin, "Wood": $Area2D / WoodSkin, 
	"Metal": $Area2D / MetalSkin, "White": $Area2D / WhiteSkin, "Gold": $Area2D / GoldSkin
}

@onready var button_move_group = $Button_Move
@onready var rail = $Button_Move / Rail
@onready var slash = $Button_Move / Slash
@onready var skins_move = {
	"Glass": $Button_Move / MoveGlass, "Wood": $Button_Move / MoveWood, 
	"Metal": $Button_Move / MoveMetal, "White": $Button_Move / MoveWhite, "Gold": $Button_Move / MoveGold
}

@onready var perfect = $Juice / perfect_sprite
@onready var great = $Juice / great_sprite
@onready var good = $Juice / good_sprite
@onready var bad = $Juice / bad_sprite
@onready var perfectmove = $Juice / perfectmove_sprite
@onready var combo_label = $Juice / ComboLabel
@onready var description_label = $Juice / DescriptionLabel

@onready var juice_node = $Juice
@onready var animjuice = $Juice / AnimationPlayer
@onready var anim = $AnimationPlayer


var target_time: float = 0.0
var note_type = 0
var target_global_pos = Vector2.ZERO
var alive_time = 0.0
var was_hit = false
var is_dragging = false
var current_skin_name = "Glass"
var note_id: int = 0

var active_touch_index: int = -1
var dragging_with_mouse: bool = false

const HAPTIC_ENABLED: = true


const TOTAL_DURATION: = 1.6333

const PERFECT_START: = 1.4
const PERFECT_END: = 1.5
const PERFECT_CENTER: = 1.45

const EARLY_SECTION: = PERFECT_START / 3.0
const LATE_SECTION: = (TOTAL_DURATION - PERFECT_END) / 3.0


const COLOR_PERFECT: = Color(0.6, 0.0, 1.0)
const COLOR_GREAT: = Color(1.0, 0.85, 0.0)
const COLOR_GOOD: = Color(0.0, 0.5, 1.0)
const COLOR_BAD: = Color(0.7, 0.0, 0.0)

func _ready():
	area_normal.visible = false
	button_move_group.visible = false
	if juice_node:
		juice_node.visible = false
	if description_label:
		description_label.visible = false

	current_skin_name = Global.selected_skin.capitalize()

	for s in skins_container:
		var is_active = (s == current_skin_name)
		skins_container[s].visible = is_active
		if is_active:
			skins_container[s].get_child(0).visible = true
			skins_container[s].get_child(1).visible = false
			skins_container[s].get_child(0).frame = note_id

	for s in skins_move:
		skins_move[s].visible = (s == current_skin_name)
		skins_move[s].frame = note_id

	var spawn_anim = current_skin_name.to_lower() + "_spawn"
	if anim.has_animation(spawn_anim):
		anim.play(spawn_anim)

func _process(delta):
	if was_hit or get_tree().paused:
		return

	alive_time += delta


	if Global.autoplay:
		if note_type == 0:
			if alive_time >= PERFECT_CENTER:
				determine_score("PERFECT")
				return
		else:
			var move_start = PERFECT_CENTER - 0.2
			var move_duration = 0.2
			if alive_time >= move_start:
				var t_move = clamp((alive_time - move_start) / move_duration, 0.0, 1.0)
				var rail_vector = target_global_pos - global_position
				skins_move[current_skin_name].global_position = global_position + (rail_vector * t_move)
				if t_move >= 1.0:
					determine_score("PERFECT_MOVE")
					return


	if note_type == 1:
		var t_slash = clamp(alive_time / PERFECT_CENTER, 0.0, 1.0)
		var local_end = to_local(target_global_pos)
		slash.position = Vector2.ZERO.lerp(local_end, t_slash)


	if alive_time >= TOTAL_DURATION:
		trigger_miss()

func setup(type: int, end_index: int):
	note_type = type
	if note_type == 0:
		area_normal.visible = true
	else:
		area_normal.visible = false
		button_move_group.visible = true
		if end_index != -1:
			var gameplay = get_tree().get_first_node_in_group("gameplay_master")
			if gameplay:
				target_global_pos = gameplay.calculate_grid_pos(end_index)

			var diff = target_global_pos - global_position
			var distance = diff.length()
			var angle = diff.angle()
			var margin = 50.0
			rail.rotation = angle

			if rail.texture:
				var tex_w = rail.texture.get_size().x
				var tex_h = rail.texture.get_size().y
				rail.centered = false
				rail.position = - diff.normalized() * margin
				var total_length = distance + (margin * 2.0)
				rail.scale.x = total_length / tex_w

				var final_offset_y = - tex_h / 2.0
				var angle_deg = rad_to_deg(angle)

				if abs(angle_deg - 90) < 10:
					final_offset_y += 0.0
				elif abs(angle_deg + 90) < 10:
					final_offset_y += 2.0
				elif abs(angle_deg) < 10:
					final_offset_y += 2.0
				elif abs(angle_deg - 180) < 10 or abs(angle_deg + 180) < 10:
					final_offset_y -= 0.0

				rail.offset.y = final_offset_y
				rail.offset.x = 0
			slash.rotation = angle
		else:
			target_global_pos = global_position

func _input(event):
	if was_hit or Global.autoplay:
		return




	if event is InputEventScreenTouch:
		if event.pressed:
			if note_type == 0:
				if _is_point_over_tap(event.position):
					determine_score()
			else:
				if active_touch_index == -1 and _is_point_over_move(event.position):
					active_touch_index = event.index
					is_dragging = true
		else:
			if event.index == active_touch_index:
				active_touch_index = -1
				is_dragging = false
		return

	if event is InputEventScreenDrag:
		if note_type == 1 and is_dragging and event.index == active_touch_index:
			_update_drag_position(event.position)
		return




	if event is InputEventMouseButton:
		if event.button_index != MOUSE_BUTTON_LEFT:
			return

		if event.pressed:
			if note_type == 0:
				if _is_point_over_tap(event.position):
					determine_score()
			else:
				if _is_point_over_move(event.position):
					dragging_with_mouse = true
					is_dragging = true
		else:
			dragging_with_mouse = false
			if active_touch_index == -1:
				is_dragging = false
		return

	if event is InputEventMouseMotion:
		if note_type == 1 and dragging_with_mouse:
			_update_drag_position(event.position)

func determine_score(forced_rating: String = ""):
	if was_hit:
		return

	was_hit = true
	is_dragging = false
	anim.stop()

	var rating = "PERFECT"

	if forced_rating != "":
		rating = forced_rating
	else:
		if alive_time < EARLY_SECTION:
			rating = "BAD"
		elif alive_time < EARLY_SECTION * 2.0:
			rating = "GOOD"
		elif alive_time < PERFECT_START:
			rating = "GREAT"
		elif alive_time <= PERFECT_END:
			rating = "PERFECT"
		elif alive_time <= PERFECT_END + LATE_SECTION:
			rating = "GREAT"
		elif alive_time <= PERFECT_END + (LATE_SECTION * 2.0):
			rating = "GOOD"
		else:
			rating = "BAD"


	if note_type == 1:
		juice_node.global_position = target_global_pos

	var main = get_tree().get_first_node_in_group("gameplay_master")
	var current_combo = 0

	var score_rating = rating
	if score_rating == "PERFECT_MOVE":
		score_rating = "PERFECT"

	if main and main.has_method("add_score"):
		main.add_score(score_rating, note_type)
		current_combo = main.get("combo")

	_trigger_haptic(rating)

	area_normal.visible = false
	button_move_group.visible = false
	play_juice_animation(rating, current_combo)

func play_juice_animation(rating: String, combo_num: int):
	perfect.visible = false
	perfectmove.visible = false
	great.visible = false
	good.visible = false
	bad.visible = false
	description_label.visible = false

	juice_node.visible = true
	juice_node.modulate.a = 1.0

	var anim_to_play = ""


	if note_type == 1:
		perfectmove.visible = true
		anim_to_play = "perfect_move"
	else:

		match rating:
			"PERFECT":
				perfect.visible = true
				anim_to_play = "perfect"
			"GREAT":
				great.visible = true
				anim_to_play = "great"
			"GOOD":
				good.visible = true
				anim_to_play = "good"
			"BAD":
				bad.visible = true
				anim_to_play = "bad"

	if animjuice.has_animation(anim_to_play):
		var anim_duration = animjuice.get_animation(anim_to_play).length

		setup_description_label(rating, anim_duration)

		if combo_num > 1:
			combo_label.text = "COMBO " + str(combo_num)
			combo_label.visible = true
			combo_label.modulate.a = 1.0
			combo_label.scale = Vector2(1.22, 1.22)

			var combo_bounce = create_tween()
			combo_bounce.tween_property(combo_label, "scale", Vector2.ONE, 0.18)\
			.set_trans(Tween.TRANS_BACK)\
			.set_ease(Tween.EASE_OUT)

			if description_label.visible:
				description_label.position.y = combo_label.position.y + 25

			var combo_tween = create_tween()
			combo_tween.tween_property(combo_label, "modulate:a", 0.0, anim_duration).set_delay(0.1)
		else:
			combo_label.visible = false
			if description_label.visible:
				description_label.position.y = combo_label.position.y

		animjuice.play(anim_to_play)
		await animjuice.animation_finished

	queue_free()

func setup_description_label(rating: String, anim_duration: float):

	if rating == "MISS":
		description_label.visible = false
		return


	var desc_text = ""
	var desc_color = Color.WHITE

	match rating:
		"PERFECT", "PERFECT_MOVE":
			desc_text = "PERFECT"
			desc_color = COLOR_PERFECT
		"GREAT":
			desc_text = "GREAT"
			desc_color = COLOR_GREAT
		"GOOD":
			desc_text = "GOOD"
			desc_color = COLOR_GOOD
		"BAD":
			desc_text = "BAD"
			desc_color = COLOR_BAD

	description_label.text = desc_text
	description_label.modulate = Color(desc_color.r, desc_color.g, desc_color.b, 1.0)
	description_label.visible = true
	description_label.scale = Vector2.ZERO


	var desc_tween = create_tween()

	desc_tween.tween_property(description_label, "scale", Vector2.ONE, 0.15)\
	.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	desc_tween.tween_interval(anim_duration * 0.4)

	desc_tween.tween_property(description_label, "modulate:a", 0.0, 0.3)\
	.set_trans(Tween.TRANS_SINE)

func trigger_miss():
	if was_hit:
		return

	was_hit = true
	is_dragging = false
	anim.stop()

	if note_type == 0:
		var container = skins_container[current_skin_name]
		container.get_child(0).visible = false
		container.get_child(1).visible = true

	var broken_anim = current_skin_name.to_lower() + "_broken"
	if anim.has_animation(broken_anim):
		anim.play(broken_anim)

	var main = get_tree().get_first_node_in_group("gameplay_master")
	if main and main.has_method("add_score"):
		_trigger_haptic("MISS")
		main.add_score("MISS", note_type)

	if anim.is_playing():
		await anim.animation_finished

	queue_free()

func is_mouse_over_distance() -> bool:
	return get_global_mouse_position().distance_to(global_position) < 70.0

func is_mouse_over_move() -> bool:
	return get_global_mouse_position().distance_to(skins_move[current_skin_name].global_position) < 80.0

func _update_drag_position(pointer_pos: Vector2):
	var rail_vector: Vector2 = target_global_pos - global_position
	var max_dist: float = rail_vector.length()

	if max_dist <= 0.001:
		return

	var rail_direction: Vector2 = rail_vector.normalized()
	var pointer_rel: Vector2 = pointer_pos - global_position
	var dot: float = pointer_rel.dot(rail_direction)
	var slide: float = clamp(dot, 0.0, max_dist)

	skins_move[current_skin_name].global_position = global_position + (rail_direction * slide)

	if slide >= max_dist * 0.9:
		determine_score()


func _is_point_over_tap(point: Vector2) -> bool:
	return point.distance_to(global_position) < 70.0


func _is_point_over_move(point: Vector2) -> bool:
	return point.distance_to(skins_move[current_skin_name].global_position) < 80.0

func _trigger_haptic(rating: String) -> void :
	if not HAPTIC_ENABLED:
		return
	if not OS.has_feature("android"):
		return
	if Global.autoplay:
		return


	match rating:
		"BAD":
			Input.vibrate_handheld(40)
		"MISS":
			Input.vibrate_handheld(60)
