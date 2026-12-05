extends StaticBody2D
@onready var sprite_2d: Sprite2D = $Sprite2D
const OBSTACLE_BOTTOM_CORNER_DAMAGE_1 = preload("uid://cdj6h4osm5mxw")
const OBSTACLE_BOTTOM_CORNER_DAMAGE_2 = preload("uid://b2mkky4fruv35")
const OBSTACLE_BOTTOM_CORNER_DAMAGE_3 = preload("uid://coladfrp7a1bc")
@onready var destroy_animation: AnimationPlayer = $DestroyAnimation

const MAX_HP = 4
var hp = MAX_HP
var hits_taken = 0

var spriteArray = [OBSTACLE_BOTTOM_CORNER_DAMAGE_1, OBSTACLE_BOTTOM_CORNER_DAMAGE_2, OBSTACLE_BOTTOM_CORNER_DAMAGE_3]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

	
func shot():
	hp -= 1
	hits_taken += 1
	if (hp == 0):
		destroy_animation.play("destroy")
		await destroy_animation.animation_finished
		queue_free()
	else:
		sprite_2d.texture = spriteArray[hits_taken - 1]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
