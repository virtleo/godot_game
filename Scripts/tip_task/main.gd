extends Node

@export var tip:Node
@export var dia:Node

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

func _on_button_pressed():
	dia.next_dialogue()
	tip.next_tip.emit()

func _on_tip_end_tip():
	get_tree().change_scene_to_file("res://scene/end.tscn")

func _on_button_2_pressed():
	dia.init_dialogue()
