extends Node2D

var rocket: Node2D = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func decide_shoot(playerPos: Vector2):
	if(get_child_count() == 0):
		queue_free()
	if(canShoot() == true):
		if !get_children():
			return
		var bottom_earthling = get_children()[-1]
		var speed = 10 - get_child_count()
		if (!rocket and (abs(playerPos.x - bottom_earthling.global_position.x) < 300)):
			rocket = bottom_earthling.shoot(speed)

func canShoot():
	var randomNumber = randi() % 75
	return randomNumber == 1
