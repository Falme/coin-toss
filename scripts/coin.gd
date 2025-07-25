class_name Coin
extends Node2D

@onready var coin_sprite : Sprite2D = %coin_sprite

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Action"):
		toss()

func toss() -> void:
	coin_sprite.frame = randi()%2

