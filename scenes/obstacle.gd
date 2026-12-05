extends StaticBody2D
const OBSTACLE_DAMAGED_1 = preload("uid://byj2ykxc6skxj")
const OBSTACLE_DAMAGE_2 = preload("uid://brofa5clocail")
const OBSTACLE_DAMAGE_3 = preload("uid://p4sk80bip2gx")
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var chip_effect_right: CPUParticles2D = $ChipEffectRight
@onready var chip_effect_left: CPUParticles2D = $ChipEffectLeft
@onready var destroy_animation: AnimationPlayer = $DestroyAnimation

const MAX_HP = 4
var hp = MAX_HP
var hits_taken = 0

var spriteArray = [OBSTACLE_DAMAGED_1, OBSTACLE_DAMAGE_2, OBSTACLE_DAMAGE_3]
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
