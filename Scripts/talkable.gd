# InteractableObject.gd
extends Area2D
@export var dialog_groups: Array[Dialogue_group]  # 在编辑器中分配对话组
@export var interaction_key: String = "talk" 
@export var talk_name: String = "item" # 默认为回车键
var dialog_index :int =0
var player_in_range: bool = false
func _ready():
	# 连接信号，检测玩家进入/离开
	connect("body_entered", _on_body_entered)
	connect("body_exited", _on_body_exited)
	# 初始隐藏提示
	$Sprite2D.visible=false
func _on_body_entered(body: Node):
	if body.is_in_group("Player"):
		player_in_range = true
		print("can_talk")
		$Sprite2D.visible=true

func _on_body_exited(body: Node):
	if body.is_in_group("Player"):
		player_in_range = false
		$Sprite2D.visible=false

func _process(_delta):
	# 玩家在范围内且按下交互键时触发对话
	if player_in_range and Input.is_action_just_pressed(interaction_key) and !DialogManager.is_talking:
		print("press_talk")
		if dialog_groups.size() > 0:
			# 通知全局对话框开始对话
			print("现在的说话index是：",DialogManager.dialog_index_group[talk_name])
			DialogManager.start_dialog(dialog_groups,DialogManager.dialog_index_group[talk_name])
			DialogManager.is_talking=true
			
