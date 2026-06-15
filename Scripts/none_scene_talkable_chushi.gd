# InteractableObject.gd
extends Area2D
@export var dialog_groups: Array[Dialogue_group]  # 在编辑器中分配对话组
@export var interaction_key: String = "talk" 
@export var talk_name: String  
@onready var timer: Timer = $Timer
var dialog_index :int =0
func _ready():
	timer.timeout.connect(_on_timer_timeout)
	timer.start()
	
	
func bk_start_talk():
	# 玩家在范围内且按下交互键时触发对话
	if !DialogManager.is_talking:
		print("background_can_talk")
		if dialog_groups.size() > 0:
			# 通知全局对话框开始对话
			print("现在的说话index是：",DialogManager.dialog_index_group[talk_name])
			DialogManager.start_dialog(dialog_groups,DialogManager.dialog_index_group[talk_name],talk_name)
			DialogManager.is_talking=true
			
func _on_timer_timeout():
	if not DialogManager.played_dialogues.get(self.talk_name,false):
		bk_start_talk()
		DialogManager.played_dialogues[self.talk_name] = true 
		print("keyishuohual") # 标记为已播放
			
			
