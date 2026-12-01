extends HBoxContainer
@onready var game: Main = $".."
const LIFE = preload("uid://cwut7bxrtrpwa")


func update_lives(lives: int) -> void:
	for i in range(get_child_count()):
		get_child(i).visible = i < lives

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(game.MAX_LIVES):
		var heart = LIFE.instantiate()
		add_child(heart)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
