extends Control
@onready var player: Player = $"../../player"

@export_group("UI")
@export var name_textbox : Label
@export var content_textbox : Label
@export var avatar : TextureRect

@export_group("Dialogue")
@export var all_dialogue : Array[Dialogue_group]
var main_dialogue : Dialogue_group
var all_index :=0
var now_talk_name
var dialogue_index := 0
var typetween : Tween

func init_dialogue():
	visible = true
	dialogue_index = 0
	Game.can_player_input=false
	if Input.mouse_mode==Input.MOUSE_MODE_HIDDEN:
		player.stop_moving_now()
	display_next()

func next_dialogue():
	if all_index >= len(all_dialogue)-1:
		return
	all_index+=1
	main_dialogue=all_dialogue[all_index]

func display_next():
	if not main_dialogue:
		main_dialogue = all_dialogue[all_index]
		
	if dialogue_index >= len(main_dialogue.dialogue_list):
		visible = false
		print("jieshuduihua")
		Game.can_player_input=true
		if now_talk_name in TakeInteractSaver.after_talk_tip_next and TakeInteractSaver.after_talk_tip_next[now_talk_name]==all_index:
				DialogManager.next_tip()
		await get_tree().create_timer(0.2).timeout
		DialogManager.is_talking=false
		
		
		return
	
	var dialogue := main_dialogue.dialogue_list[dialogue_index]
	name_textbox.text = dialogue.name
	
	if typetween and typetween.is_running():
		typetween.kill()
		content_textbox.text=dialogue.content
		dialogue_index += 1
	else:
		typetween = get_tree().create_tween()
		content_textbox.text = ""
		for chr in dialogue.content:
			typetween.tween_callback(func(): content_textbox.text+=chr).set_delay(0.05)
		typetween.tween_callback(func(): dialogue_index+=1)
		avatar.texture = dialogue.avatar
func insert_dialogue(groups: Array,index:int,talk_name:String)->void:
	all_dialogue=groups
	all_index=index
	main_dialogue = all_dialogue[all_index]
	now_talk_name=talk_name
	init_dialogue()
func _ready():
	DialogManager.register_dialog_ui(self)
	visible = false
func _process(delta: float) -> void:
	if DialogManager.is_talking:
		Buttonmanager.set_buttons_state(false)
	else:
		Buttonmanager.set_buttons_state(true)
func _input(event):
	if event.is_action_pressed("talk") and DialogManager.is_talking:
		if MouseClickLimit.can_click():
			print("can_click")
			display_next()
		else:
			print("haibuxing")
		
