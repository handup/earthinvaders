extends Node2D

var rocket: Node2D = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func decide_shoot(playerPos: Vector2):
	if(canShoot()):
		for earthling in get_children():
			print("Before", rocket)
			if (!rocket and canShoot() and (abs(playerPos.x - global_position.x) < 200)):
				rocket = earthling.shoot()

func canShoot():
	return (randi() % 10 == 2)
