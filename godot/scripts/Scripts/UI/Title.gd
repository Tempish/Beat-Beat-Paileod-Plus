extends Control

@onready var vocaloids = $Vocaloids
@onready var fog_screen = $BlackBackground
@onready var miku_entity = $GameLayer / MikuEntity
@onready var miku_body = $GameLayer / MikuEntity / MikuBody
@onready var miku_mouth = $GameLayer / MikuEntity / MikuMouth
@onready var music = $MenuMusic
@onready var start_button = $UI_Layout / StartButton
@onready var logo = $UI_Layout / TitleLogo

var rng = RandomNumberGenerator.new()

func _ready():

	fog_screen.visible = false
	vocaloids.position.y = 480
	miku_entity.position.y = 800
	start_button.modulate.a = 0
	logo.modulate.a = 0
	miku_mouth.frame = 0

	music.play()
	play_intro()

func play_intro():
	var tween = create_tween()


	tween.tween_property(vocaloids, "position:y", 90, 1.0).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(logo, "modulate:a", 1.0, 1.5)



	tween.tween_property(start_button, "modulate:a", 1.0, 0.5)



	get_tree().create_timer(12.0).timeout.connect(_on_miku_arrival_time)

func _on_miku_arrival_time():

	fog_screen.visible = true
	miku_mouth.frame = 4

	var miku_tween = create_tween()


	miku_tween.tween_property(miku_entity, "position:y", 283, 1.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)


	miku_tween.finished.connect( func():
		start_miku_idle()
	)



func start_miku_idle():
	_blink_loop()
	_talk_loop()

func _blink_loop():
	miku_body.frame = 1
	await get_tree().create_timer(0.15).timeout
	miku_body.frame = 0

	get_tree().create_timer(rng.randf_range(2.0, 6.0)).timeout.connect(_blink_loop)

func _talk_loop():

	var frames_fala = [0, 1, 2, 3, 4, 5]

	for i in range(rng.randi_range(4, 10)):
		miku_mouth.frame = frames_fala[rng.randi_range(0, frames_fala.size() - 1)]
		await get_tree().create_timer(0.3).timeout

	miku_mouth.frame = 0
	get_tree().create_timer(rng.randf_range(1.5, 4.0)).timeout.connect(_talk_loop)

func _on_start_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/song_select.tscn")
