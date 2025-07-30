class_name Click extends Node2D

@onready var animation : AnimationPlayer = %click_animation

func click() -> void:
	animation.play("click")
