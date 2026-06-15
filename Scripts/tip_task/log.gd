extends Control

@export var textin:LineEdit
@export var textout:Label
@export var llm:Node

# Called when the node enters the scene tree for the first time.
func _ready():
	textin.text_submitted.connect(talk)

func talk(new_text):
	var response1 = await llm.request(new_text)
	textout.text=response1
