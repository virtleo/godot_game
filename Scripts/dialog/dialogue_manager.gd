extends Control

@export_group("UI")
@export var name_textbox : Label
@export var content_textbox : Label
@export var avatar : TextureRect

@export_group("Dialogue")
@export var main_dialogue : Dialogue_group

var dialogue_index := 0
var typetween : Tween

func display_next():
	if dialogue_index >= len(main_dialogue.dialogue_list):
		visible = false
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

func _ready():
	display_next()

func _on_click(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		display_next()
