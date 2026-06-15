extends StaticBody2D

	
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var sprite_name:String
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED_HIDDEN)
	animated_sprite_2d.play(TakeInteractSaver.now_map_1)
func change_my_sprite(sprite_name:String):
	animated_sprite_2d.play(sprite_name)
	TakeInteractSaver.now_map_1=sprite_name
