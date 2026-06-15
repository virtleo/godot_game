extends Node2D

# 转场遮罩和动画节点
@onready var 转场遮罩 = $转场遮罩
@onready var 转场动画 = $转场遮罩/转场动画

var dialogue_index := 0
var dialogues := [
	{"name": "宋应星", "content": "天孙机杼，传巧人间。此坊昔有良工，织锦如霞。今技几绝，汝当重振其艺。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "听起来好厉害！我要怎么做呢？", "avatar": "res://preface/assets/疑惑.png"},
	{"name": "宋应星", "content": "「知丝源之所自」，当自养蚕始。饲健蚕，收良茧，此百工之本也。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "养蚕！！！！可是我从来没做过，不知道该怎么做......", "avatar": "res://preface/assets/惊讶.png"},
	{"name": "宋应星", "content": "勿惧！循序渐进，必有所成。吾当助汝。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "那好吧。那，那个......蚕我只在书中见过，有点紧张。", "avatar": "res://preface/assets/木小匠头像1.png"},
	{"name": "宋应星", "content": "然！蚕者，天虫也。吾已备日程，汝可渐习之。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "好的宋先生，我会努力的。", "avatar": "res://preface/assets/无奈.png"},
	{"name": "宋应星", "content": "「治乱经纶」之道，贵在持恒。但有所惑，吾必应之。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "嗯！", "avatar": "res://preface/assets/开心.png"}
]

var is_typing := false
var current_tween: Tween = null
var move_finished := false
var is_last_dialogue := false
var is_transitioning := false  # 新增：防止重复转场

func _ready():
	#$车轮.start_roll()
	$tips.visible=false
	$"对话框UI".visible=false
	$木小匠.position = Vector2(-257, -244)
	$木小匠.modulate=0

	
	$对话框UI/对话框/对话内容.autowrap_mode = TextServer.AUTOWRAP_WORD
	$对话框UI/对话框/对话内容.custom_minimum_size = Vector2(780, 0)
	
	$打字音效.stream = load("res://preface/assets/打字音效.wav")
	$打字音效.volume_db = -5
	
	move_finished = false
	is_last_dialogue = false

func display_opening_text():
	#var opening_text = "欢迎来到蚕宝宝的世界......"
	#var opening_text_index := 0
	#var opening_text_label = $OpeningText
	#opening_text_label.text = ""
	#opening_text_label.modulate = Color(1, 1, 1, 1)
	#
	#await get_tree().create_timer(1.0).timeout
	#
	#while opening_text_index < len(opening_text):
		#$打字音效.play()
		#opening_text_label.text += opening_text[opening_text_index]
		#opening_text_index += 1
		#await get_tree().create_timer(0.2).timeout
#
	#$打字音效.stop()
	#await get_tree().create_timer(0.8).timeout
	
	#var tween = create_tween()
	#tween.tween_property(opening_text_label, "modulate:a", 0.0, 0.5)
	#await tween.finished
	#
	#opening_text_label.text = ""
	start_fade_in()

func start_fade_in():
	转场动画.play("淡入_begin")
	await 转场动画.animation_finished
	await get_tree().create_timer(0.5).timeout
	
	$木小匠/木小匠动画.play("move_in")
	await $木小匠/木小匠动画.animation_finished
	await get_tree().create_timer(1.0).timeout
	move_finished=true
	$tips.visible=true
	$"对话框UI".visible=true
	start_dialogue()
	
func start_dialogue():
	dialogue_index = 0
	display_next_dialogue()

func display_next_dialogue():
	if is_transitioning:  # 防止重复触发
		return
		
	if dialogue_index >= len(dialogues):
		await get_tree().create_timer(0.5).timeout
		_on_dialogue_finished()
		return
	
	is_last_dialogue = (dialogue_index == len(dialogues) - 1)
	var dialogue = dialogues[dialogue_index]
	$对话框UI/对话框/角色名.text = dialogue["name"]
	$对话框UI/角色头像.texture = load(dialogue["avatar"])
	
	$打字音效.play()
	is_typing = true
	$对话框UI/对话框/对话内容.text = ""
	
	current_tween = create_tween()
	for chr in dialogue["content"]:
		current_tween.tween_callback(func(): $对话框UI/对话框/对话内容.text += chr).set_delay(0.05)
	
	current_tween.tween_callback(func(): 
		is_typing = false
		$打字音效.stop()
	)
	
func _on_dialogue_finished():
	$"对话框UI".visible=false
	# 1. 启动轮子
	$车轮.start_roll()
	
	# 2. 等待轮子完成
	await $车轮.wheel_finished
	
	# 3. 才开始淡出
	start_fade_out()
	
func start_fade_out():
	转场动画.play("淡出")
	await 转场动画.animation_finished
	
	if ResourceLoader.exists("res://scene/help_menu/help_menu.tscn"):
		get_tree().change_scene_to_file("res://scene/help_menu/help_menu.tscn")  
	else:
		push_error("场景不存在！路径：res://scene/help_menu/help_menu.tscn")
	
	转场动画.play("淡入")
	
func _input(event):
	if not move_finished:
		return
		
	if event is InputEventMouseButton and event.pressed:
		$点击音效.play()

		if is_typing:
			if current_tween:
				current_tween.kill()
			$打字音效.stop()
			is_typing = false

		if dialogue_index < len(dialogues) - 1:
			dialogue_index += 1
			display_next_dialogue()
		else:
			if dialogue_index<10:
				$对话框UI/对话框/对话内容.text = dialogues[dialogue_index]["content"]
				dialogue_index += 1  # 让索引超出范围触发结束流程
				display_next_dialogue()


func _on_video_stream_player_finished() -> void:
	display_opening_text()
