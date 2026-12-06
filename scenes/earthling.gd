extends StaticBody2D
const rocket = preload("uid://co27dlwb005te")
@onready var game: Main = $"../../.."
@onready var death_sound: AudioStreamPlayer2D = $DeathSound
@onready var death_player: AnimationPlayer = $DeathPlayer
@onready var earthling_shoot_sound: AudioStreamPlayer2D = $EarthlingShootSound


var spawnedRocket = null

signal death

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func shot():
	game._on_enemy_death(100)
	death_player.play("death")
	await death_player.animation_finished
	queue_free()

func shoot(speed: float):
	if spawnedRocket || death_player.is_playing(): 
		return
	print("shooting")
	earthling_shoot_sound.play()
	var rocketNode: RigidBody2D = rocket.instantiate()
	spawnedRocket = rocketNode
	rocketNode.top_level = true
	# TODO: maybe look into it at some point MAYBE
	rocketNode.position = global_position
	rocketNode.position.x += 16
	rocketNode.position.y += 20
	rocketNode.linear_velocity.y = 250 + speed * 10
	game.add_child(rocketNode)
	return spawnedRocket
