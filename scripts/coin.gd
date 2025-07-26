class_name Coin
extends Node2D

@onready var coin_sprite : Sprite2D = %coin_sprite
@onready var timer : Timer = %timer

@export var ambient_song : AmbientSong

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Action"):
		toss(coin_sprite)

func toss(_sprite : Sprite2D) -> void:
	_sprite.frame = randi()%2
	ambient_song.start_audio()
	timer.start()


func _on_timer_timeout() -> void:
	ambient_song.stop_audio()

func randomizer() -> int:
	return 10
