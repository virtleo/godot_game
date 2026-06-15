extends Node2D
@export var dialog_groups: Array[Dialogue_group]  # 在编辑器中分配对话组
@export var interaction_key: String = "talk" 
@export var talk_name: String  
var dialog_index :int =0
func bk_start_talk(index:int):
	# 玩家在范围内且按下交互键时触发对话
	if !DialogManager.is_talking:
		print("background_can_talk")
		DialogManager.start_dialog(dialog_groups,index,talk_name)
		DialogManager.is_talking=true
