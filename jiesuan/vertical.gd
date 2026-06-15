extends Control
@onready var timer: Timer = $Timer
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $Sprite2D/AnimationPlayer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
var is_fading:bool=false
@export var texts:Texts
@export var label:Label
@export var button:Button
var index=0
signal fin
func vertical(text:String,label:Label,gap=1):
	var text_array=text.split("\n")
	var max_len=0
	for i in text_array:
		if len(i)>max_len:
			max_len=len(i)
	var ver_text=""
	var x=len(text_array)-1
	var y=0
	while y<max_len:
		x=len(text_array)-1
		while x>=0:
			if len(text_array[x])<=y:
				ver_text+=" "
			else:
				ver_text+=text_array[x][y]
			for k in range(gap):
				ver_text+=" "
			x-=1
		ver_text+="\n"
		y+=1
	label.text=ver_text

# Called when the node enters the scene tree for the first time.
func _ready():
	button.visible=false
	sprite_2d.play("1")
	audio_stream_player_2d.play()
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	timer.start()
	

func _on_texture_rect_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT and event.pressed:
		if MouseClickLimit.can_click() and !is_fading:
			if index>=len(texts.content)-1:
				fin.emit()
				return
			var tween=get_tree().create_tween()
			is_fading=true
			tween.tween_property(label,"modulate",Color(0,0,0,0),1.0)
			tween.tween_callback(next_page)
			tween.tween_property(label,"modulate",Color(0,0,0,1),1.0)
			await get_tree().create_timer(2.0).timeout
			is_fading=false
			print("can_click")
		else:
			print("nonono")

func next_page():
	index+=1
	vertical(texts.content[index],label,3)

func _if_fin() -> void:
	button.visible=true


func _on_timer_timeout() -> void:
	animation_player.play("fade_out")
	label.modulate=Color(0,0,0,0)
	vertical(texts.content[index],label,3)
	var tween=get_tree().create_tween()
	is_fading=true
	tween.tween_property(label,"modulate",Color(0,0,0,1),3.0)
	await get_tree().create_timer(3.0).timeout
	is_fading=false
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE) # Replace with function body.
