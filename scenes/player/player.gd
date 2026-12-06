extends CharacterBody2D
const rocket = preload("res://scenes/player/rocket.tscn")
@onready var game: Node2D = $".."
@onready var shoot_sound: AudioStreamPlayer2D = $ShootSound


const SPEED = 500.0
const JUMP_VELOCITY = -400.0
var spawnedRocket = null

signal death

func _ready() -> void:
	position = Vector2(560, 593)
	rotation_degrees = -90

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		shoot()

	var direction := Input.get_axis("moveLeft", "moveRight")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
func shot():
	death.emit()
	queue_free()

func shoot():
	if spawnedRocket: 
		return
	shoot_sound.play()
	var rocketNode: RigidBody2D = rocket.instantiate()
	spawnedRocket = rocketNode
	rocketNode.top_level = true
	rocketNode.position = position
	rocketNode.position.y -= 30
	rocketNode.linear_velocity.y = -500
	game.add_child(rocketNode)
