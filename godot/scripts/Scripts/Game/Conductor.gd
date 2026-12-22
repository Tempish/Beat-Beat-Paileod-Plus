extends Node

signal time_updated(current_msec: int)

@onready var video_player = get_node("../VideoStreamPlayer")

func _process(_delta):
	if video_player.is_playing():


		var current_msec = int(video_player.stream_position * 1000)
		time_updated.emit(current_msec)
