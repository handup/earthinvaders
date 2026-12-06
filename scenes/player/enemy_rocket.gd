extends "res://scenes/player/rocket.gd"
@onready var hit_sound: AudioStreamPlayer2D = $HitSound
@onready var destroy_animation: AnimationPlayer = $DestroyAnimation

func shot():
	# this doesn't work
	destroy_animation.play("destroy")
	await destroy_animation.animation_finished
	queue_free()
