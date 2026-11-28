extends StaticBody2D

var hp = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

	
func shot():
	hp -= 1
	if (hp == 0):
		queue_free()
	else:
		modulate.a -= 0.2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
