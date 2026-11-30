extends StaticBody2D
const rocket = preload("uid://co27dlwb005te")
@onready var game: Main = $"../../.."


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
	queue_free()

func shoot(speed: float):
	if spawnedRocket: 
		return
	var rocketNode: RigidBody2D = rocket.instantiate()
	spawnedRocket = rocketNode
	rocketNode.top_level = true
	# TODO: maybe look into it at some point MAYBE
	rocketNode.position = global_position
	rocketNode.position.y += 20
	rocketNode.linear_velocity.y = 500 + speed * 10
	add_child(rocketNode)
	return spawnedRocket
