# InteractableObject.gd
extends Area2D
@export var dialog_groups: Array[Dialogue_group]  # 在编辑器中分配对话组
@export var interaction_key: String = "talk" 
@export var talk_name: String  
var dialog_index :int =0
func bk_start_talk():
	if !DialogManager.is_talking:
		print("background_can_talk")
		if dialog_groups.size() > 0:
			# 通知全局对话框开始对话
			print("现在的说话index是：",DialogManager.dialog_index_group[talk_name])
			DialogManager.start_dialog(dialog_groups,DialogManager.dialog_index_group[talk_name],talk_name)
			DialogManager.is_talking=true
			
			
			
