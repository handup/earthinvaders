extends Node2D
@onready var movement: Timer = $Movement
@onready var player: CharacterBody2D = $"../Player"
@onready var game: Node2D = $".."

const MOVEMENT_DISTANCE = 30
var direction = MOVEMENT_DISTANCE
var movementCounter = 1
var currentRow = 0

func _physics_process(delta: float) -> void:
	match game.currentState:
		Main.State.PLAYING:
			movement.paused = false
			print(delta)
			shootIfPlayerClose()
		Main.State.PAUSE, Main.State.GAME_OVER:
			movement.paused = true
			pass
		
func shootIfPlayerClose():
	if !player or get_tree().get_nodes_in_group("enemy_rocket").size() > 3: return
	for earthling_column in get_children():
		if earthling_column.has_method("decide_shoot"):
			earthling_column.decide_shoot(player.position)

func _on_movement_timeout():
	if movementCounter % 20 == 0:
		for earthling in get_tree().get_nodes_in_group("E_Row" + str(currentRow + 1)):
			earthling.position.y += MOVEMENT_DISTANCE
	else:
		for earthling in get_tree().get_nodes_in_group("E_Row" + str(currentRow + 1)):
			earthling.position.x += direction

	if(currentRow == 5):
		currentRow = 0
		movementCounter += 1
		if(movementCounter % 20 == 0):
			direction *= -1
	else:
		currentRow += 1
