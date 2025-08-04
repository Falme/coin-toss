class_name Coin
extends Node2D

@onready var coin_base : Sprite2D = %coin_base
@onready var coin_sprite : Sprite2D = %coin_sprite
@onready var timer : Timer = %timer

@export var click : Click
@export var ambient_song : AmbientSong
@export var flipping_animation : AnimationPlayer

var can_toss : bool = true

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Action"):
		toss()

func toss() -> void:
	if not can_toss:
		return

	can_toss = false
	coin_sprite.visible = false
	coin_base.visible = false
	flipping_animation.play("flipping")

	if ambient_song != null: 
		ambient_song.start_audio()

	if timer != null: 
		timer.wait_time = randf()+1
		timer.start()

func _on_timer_timeout() -> void:
	coin_sprite.visible = true
	coin_base.visible = true
	flipping_animation.play("endflip")
	ambient_song.stop_audio()
	click.click()
	change_sprite_frame(coin_sprite, randomizer())
	can_toss = true

func change_sprite_frame(_sprite : Sprite2D, _frame : int) -> bool:
	if _sprite == null:
		return false

	_frame = clamp(_frame, 0, (_sprite.hframes * _sprite.vframes) -1)
	_sprite.frame = _frame

	return true

func randomizer() -> int:
	return randi()%2
