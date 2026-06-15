extends Node2D
@onready var map: StaticBody2D = $map
@onready var inventoryui: CanvasLayer = $inventoryui
@onready var before_tip_talk: Node2D = $before_tip_talk
@onready var control: Control = $CanvasLayer2/Control

func _ready():
	set_process_input(true)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tip()

	
func _input(event):
	# 处理鼠标释放事件
	if event is InputEventMouseButton && !event.pressed:
		if Inventory.dragged_item != {}:
			Inventory.complete_drag(false)
func get_tip():
	DialogManager.now_tip=$CanvasLayer2/Control


func _on_cut_sangye_place_change_sprite() -> void:
	map.change_my_sprite("2") 
	TakeInteractSaver.now_place_mouse_zone_2["take_sui_sangye"]=Control.MOUSE_FILTER_STOP

func _on_take_sui_sangye_change_sprite() -> void:
	map.change_my_sprite("1") # Replace with function body.
	print("fanhui1")
func _on_control_talk_before_next_tip() -> void:
	if before_tip_talk.dialog_groups[DialogManager.tip_count[control.tip_name]]:
		before_tip_talk.bk_start_talk(DialogManager.tip_count[control.tip_name])
	else:
		print("wuneirog")
