extends StaticBody2D

@onready var sprite_2d_2: Sprite2D = $Sprite2D2
	
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var sprite_name:String

func _ready() -> void:
	if TakeInteractSaver.now_4_visible[0]:
		sprite_2d_2.visible=true
func _on__shihui_place_change_sprite() -> void:
	sprite_2d_2.visible=true
	TakeInteractSaver.now_4_visible[0]=true
