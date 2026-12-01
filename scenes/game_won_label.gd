extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_game_state_changed(state: Main.State) -> void:
	if state == Main.State.GAME_WON:
		text = "You won. Earthlings annihilated, congratulations on your genocide."
		visible = true
	elif state == Main.State.GAME_OVER:
		text = "You lost. Earthlings prevail, press enter to rewrite history."
		visible = true
	else: 
		visible = false
