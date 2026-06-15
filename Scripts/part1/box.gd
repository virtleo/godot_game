extends Node2D
@onready var get_gameitem: Area2D = $get_gameitem
@onready var area_2d: Interactable = $Area2D


func _on_area_2d_can_take() -> void:
	if is_instance_valid(get_gameitem):
		if !get_gameitem.is_taked:
			TakeInteractSaver.can_take[get_gameitem.item_data["name"]]= not TakeInteractSaver.can_take[get_gameitem.item_data["name"]]
