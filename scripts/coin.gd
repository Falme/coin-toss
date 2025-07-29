class_name Coin
extends Node2D

@onready var coin_sprite : Sprite2D = %coin_sprite
@onready var timer : Timer = %timer

@export var ambient_song : AmbientSong

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Action"):
		toss(coin_sprite)

func toss(_sprite : Sprite2D) -> void:
	change_sprite_frame(_sprite, randomizer())
	if ambient_song != null: 
		ambient_song.start_audio()
	if timer != null: 
		timer.start()

func _on_timer_timeout() -> void:
	ambient_song.stop_audio()

func change_sprite_frame(_sprite : Sprite2D, _frame : int) -> bool:
	if _sprite == null:
		return false

	_frame = clamp(_frame, 0, (_sprite.hframes * _sprite.vframes) -1)
	_sprite.frame = _frame

	return true

func randomizer() -> int:
	return randi()%2
