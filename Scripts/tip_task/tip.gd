extends Control
@export var label:Label
@export var tip_text:Tips
@export var talk_change_time:Dictionary
@export var interact_change_time:Dictionary
@export var take_change_time:Dictionary
@export var insert_talk:Dictionary
var is_changing_tip:bool=false
signal next_tip
signal start_talk
signal talk_before_next_tip
signal after_talk_next_tip
@export var tip_name:String
var is_before_tip_talking:bool=false
# Called when the node enters the scene tree for the first time.
@onready var before_tip_talk: Node2D = $"../../before_tip_talk"
func _process(delta: float) -> void:#存放
	if is_changing_tip:
		for i in talk_change_time:
			if DialogManager.tip_count[tip_name]==i:
				DialogManager.change_index(talk_change_time[i])
		for i in interact_change_time:
			if DialogManager.tip_count[tip_name]==i:
				TakeInteractSaver.can_interact[interact_change_time[i]]=!TakeInteractSaver.can_interact[interact_change_time[i]]
				print(interact_change_time[i],"可以交互了")
		for i in take_change_time:
			if DialogManager.tip_count[tip_name]==i:
				TakeInteractSaver.can_take[take_change_time[i]]=!TakeInteractSaver.can_take[take_change_time[i]]
				print("改变take",TakeInteractSaver.can_take[take_change_time[i]])
		for i in insert_talk:
			if DialogManager.tip_count[tip_name]==i:
				start_talk.emit(insert_talk[i])
				print("start_talk_emit")
	is_changing_tip=false

func _ready():
	next_tip.connect(to_next_tip)
	label.text=tip_text.content[DialogManager.tip_count[tip_name]]
	after_talk_next_tip.connect(to_after_talk_next_tip)
func to_next_tip():
	talk_before_next_tip.emit()
	print(DialogManager.tip_count[self.tip_name])
	if before_tip_talk.dialog_groups[DialogManager.tip_count[self.tip_name]]:
		await DialogManager.talk_over
		after_talk_next_tip.emit()
	else:
		after_talk_next_tip.emit()
func _input(event):
	if event.is_action_pressed("tiptip"):
		print("next_tip")
		to_next_tip()
func to_end_tip():
	print('over')
	Game.end_index+=1
	Game.into_plane_black(Game.game_end[Game.end_index])
func to_after_talk_next_tip():
	DialogManager.tip_count[tip_name]+=1
	is_changing_tip=true
	if DialogManager.tip_count[tip_name]>=len(tip_text.content):
		to_end_tip()
		return
	label.text=tip_text.content[DialogManager.tip_count[tip_name]]
	is_before_tip_talking=false
	print("next_tip")
