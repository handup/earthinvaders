extends CharacterBody2D
@onready var death_animation: AnimationPlayer = $DeathAnimation

const SPEED = 100

signal death

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2(1300, 20)

func _process(delta: float) -> void:
	position.x -= delta * SPEED
	
func shot() -> void:
	death.emit()
	death_animation.play("break")
	await death_animation.animation_finished
	queue_free()
