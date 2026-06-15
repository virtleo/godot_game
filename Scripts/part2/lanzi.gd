extends Node2D
@onready var get_gameitem: Area2D = $get_gameitem
@onready var area_2d: Interactable = $Area2D
@onready var sprite_2d: Sprite2D = $get_gameitem/Sprite2D
func _on_get_gameitem_after_take() -> void:
	sprite_2d.visible=false
	print("naquhaol") # Replace with function body.
