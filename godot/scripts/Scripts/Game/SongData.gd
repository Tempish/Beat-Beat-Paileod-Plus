extends Resource
class_name SongData

@export var title: String = ""
@export var cover_image: Texture2D
@export var background_image: Texture2D
@export var preview_audio: AudioStream
@export var video_file: VideoStream

@export var is_secret: bool = false

@export_group("Beat Map")
@export_file("*.btm", "*.xml") var beatmap_easy: String
@export_file("*.btm", "*.xml") var beatmap_normal: String
@export_file("*.btm", "*.xml") var beatmap_hard: String

@export_group("Dificuldade (Estrelas)")
@export_range(1, 8) var easy_stars: int = 1
@export_range(1, 8) var normal_stars: int = 1
@export_range(1, 8) var hard_stars: int = 1

@export_group("Pontuações Máximas")
@export var easy_score: int = 0
@export var normal_score: int = 0
@export var hard_score: int = 0
