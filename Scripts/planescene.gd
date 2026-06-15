extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $map/AnimatedSprite2D
@onready var fang_bu: Control = $fang_bu
@onready var bk_talk_2: Area2D = $bk_talk2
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

func _on_control_change_sprite() -> void:
	animated_sprite_2d.play("2")
	TakeInteractSaver.now_map_1="2" # Replace with function body.
	fang_bu.mouse_filter=Control.MOUSE_FILTER_STOP
	TakeInteractSaver.now_place_mouse_zone_1[fang_bu.self_name]=Control.MOUSE_FILTER_STOP

func _on_fang_bu_change_sprite() -> void:
	animated_sprite_2d.play("3")
	TakeInteractSaver.now_map_1="3"# Replace with function body.


func _on_control_start_talk(name:String) -> void:
	var talk_items =get_tree().get_nodes_in_group("talk_item")
	for i in talk_items:
		if i.talk_name==name:
				i.bk_start_talk()
	# Replace with function body.


func _on_control_talk_before_next_tip() -> void:
	if before_tip_talk.dialog_groups[DialogManager.tip_count[control.tip_name]]:
		before_tip_talk.bk_start_talk(DialogManager.tip_count[control.tip_name])
	else:
		print("wuneirog") # Replace with function body.
