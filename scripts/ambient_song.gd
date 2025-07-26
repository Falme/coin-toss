class_name AmbientSong
extends AudioStreamPlayer

var this : AudioStreamPlayer = self
@onready var clap : AudioStreamPlayer = %clap

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Start"):
		start_audio()
	if Input.is_action_just_pressed("Stop"):
		stop_audio()

func start_audio() -> void:
	this.play()

func stop_audio() -> void:
	this.stop()
	clap.play()
