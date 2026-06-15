extends Node
signal talk_over
@export var tip_count:Dictionary#存放一个场景的tip执行到哪了(键是string，值是count)
var dialog_ui: Node = null  # 用于存储外部对话框场景的引用
var is_talking:bool =false:
	set(value):
		is_talking=value
		if !is_talking:
			emit_signal("talk_over")
@export var dialog_index_group:Dictionary#键是string（talkable名字），值是index
static var played_dialogues:Dictionary
var now_tip:Control
func start_dialog(groups: Array[Dialogue_group],index:int,talk_name:String):
	if dialog_ui != null:
		dialog_ui.insert_dialogue(groups,index,talk_name)
	else:
		push_error("Dialog UI not assigned!")

func register_dialog_ui(ui_node: Node):
	dialog_ui = ui_node
func change_index(name:String)->void:
	dialog_index_group[name]+=1
	print("change",name,":",dialog_index_group[name])
func next_tip():
	if now_tip:
		print(now_tip)
		now_tip.to_next_tip()
