extends Node2D

# 转场遮罩和动画节点
@onready var 转场遮罩 = $转场遮罩
@onready var 转场动画 = $转场遮罩/转场动画
@onready var 木小匠 = $木小匠
@onready var camera = $CameraAnimationPlayer/MainCamera  # 摄像机节点
@onready var camera_animation_player = $CameraAnimationPlayer  # 摄像机动画节点
@onready var 对话框UI = $对话框UI  # 对话框节点
@onready var 镜头=$书房背景/AnimationPlayer
@onready var 对话内容=$对话框UI/Control/对话框/对话内容
var is_over:bool=false
# 对话相关
var dialogue_index := 0
var 	already_finish:bool =false
var dialogues := [
	{"name": "木小匠", "content": "《天工开物》？这本书怎么会在我的书桌上？", "avatar": "res://preface/assets/现代疑惑.png"},
	{"name": "宋应星", "content": "少年勿轻此书，其中藏有天地玄机，万物造化之理。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "谁？谁在说话？", "avatar": "res://preface/assets/现代惊讶.png"},
	{"name": "宋应星", "content": "吾乃宋应星，此书著者。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "宋先生？！真的是宋先生吗？哎，等等，那您为何会来到这里？", "avatar": "res://preface/assets/现代惊讶.png"},
	{"name": "宋应星", "content": "此书载华夏百工之智，万物造化之妙，因缘际会，引汝入此奇境。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "您的意思是让我穿越到天工开物的世界吗？", "avatar": "res://preface/assets/现代疑惑.png"},
	{"name": "宋应星", "content": "宋子曰：“上古神农氏若存若亡，然味其徽号，两言至今存矣。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "宋应星", "content": "生人不能久生，而五谷生之。五谷不能自生，而生人生之。”", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "宋应星", "content": "此书非寻常文字，乃百工造化之枢机。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "这......听起来像是关于农业的智慧？", "avatar": "res://preface/assets/木小匠现代头像.png"},
	{"name": "宋应星", "content": "天工开物，上穷天纪，下悉人伦。农桑为本，百工为用，皆载其中。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "正好啊，我对天工开物中的世界很感兴趣！", "avatar": "res://preface/assets/现代疑惑.png"},
	{"name": "宋应星", "content": "欲返尘世，须解书中三艺：一曰天孙机杼，二曰神农耕稼，三曰鲁班规矩。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "三艺是什么？我不太明白。", "avatar": "res://preface/assets/木小匠现代头像.png"},
	{"name": "宋应星", "content": "天工三艺，各具玄机。织染之巧，稼穑之艰，木作之精，任君择一而习之。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "噢！三艺是指纺织、种植、榫卯工艺。", "avatar": "res://preface/assets/木小匠现代头像.png"},
	{"name": "木小匠", "content": "纺织听起来很有趣，但榫卯工艺也很吸引我......", "avatar": "res://preface/assets/木小匠现代头像.png"},
	{"name": "宋应星", "content": "百工之事，不可遽择。宜先观其形制，考其源流，而后定夺。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "木小匠", "content": "好的宋先生！", "avatar": "res://preface/assets/现代开心.png"},
	{"name": "宋应星", "content": "今先遣汝赴织室，愿汝此行，既得百工之巧，更悟匠心之道。", "avatar": "res://preface/assets/宋应星头像.png"},
	{"name": "宋应星", "content": "天工开物，造化无穷。", "avatar": "res://preface/assets/宋应星头像.png"},
]

var is_typing := false  # 用于判断是否正在打字
var current_tween: Tween = null  # 用于存储当前的打字动画
var walking_finished := false
var is_last_dialogue := false


func _ready():
	## 初始化对话框和提示不可见
	$对话框UI.visible=false
	$"对话框UI/Control/tips"	.visible=false
	
	
	# 设置木小匠的初始位置为窗户边
	$木小匠.position = Vector2(198, 430)  # 根据你的场景调整坐标
	
	# 立即开始打字
	display_opening_text()
	
	对话内容.autowrap_mode = TextServer.AUTOWRAP_WORD  # 启用按单词分行
	对话内容.custom_minimum_size = Vector2(780, 0)  # 设置最小宽度
	
	# 加载打字音效
	$打字音效.stream = load("res://preface/assets/打字音效.wav")  # 确保路径正确
	$打字音效.volume_db = -5  # 调整音量（可选）
	
	walking_finished = false  # 初始禁止点击
	is_last_dialogue = false
	
func display_opening_text():
	# 显示开头文字
	var opening_text = "每一本书都是一扇通往未知世界的大门......"
	var opening_text_index := 0
	var opening_text_label = $OpeningText  # 假设你已经添加了一个 Label 节点作为开头文字显示
	opening_text_label.text = ""  # 初始化为空
	opening_text_label.modulate = Color(1, 1, 1, 1)  # 确保文字是白色且不透明
	
	# 等待 1 秒再开始打字
	await get_tree().create_timer(1.0).timeout
	
	while opening_text_index < len(opening_text):
		$打字音效.play()  # 播放打字音效
		opening_text_label.text += opening_text[opening_text_index]
		opening_text_index += 1
		await get_tree().create_timer(0.2).timeout  # 调整打字速度为 0.3 秒/字

	# 打字完成，停止打字音效
	$打字音效.stop()
	
	# 打字完成后，等待 0.8 秒
	await get_tree().create_timer(0.8).timeout
	
	# 文字淡出效果
	var tween = create_tween()
	tween.tween_property(opening_text_label, "modulate:a", 0.0, 0.5)  # 透明度从 1 变为 0，持续 0.8 秒
	await tween.finished  # 等待淡出动画完成
	
	opening_text_label.text = ""
	
	# 等待 1 秒后开始淡入动画
	#await get_tree().create_timer(0.2).timeout
	start_fade_in()

func start_fade_in():
	#$对话框UI.visible=true
	# 播放淡入动画
	转场动画.play("淡入_begin")
	
	# 等待淡入动画完成
	await 转场动画.animation_finished
	$对话框UI.visible=true
	
	start_walking()
	
func start_walking():
	# 淡入动画完成后，开始木小匠的行走动画
	$木小匠/木小匠动画.play("walk_animation")
	$背景音乐.play()
	
	# 等待木小匠走到书桌旁
	await $木小匠/木小匠动画.animation_finished
	
	
	await get_tree().create_timer(0.8).timeout #等待0.8秒再移动镜头
	
	# 播放俯视特写动画
	$CameraAnimationPlayer.play("book_closeup")
	await $CameraAnimationPlayer.animation_finished
	walking_finished = true  # 特写动画完成才允许点击
	$对话框UI/Control/tips.visible=true
	
	# 开始对话
	start_dialogue()
	
func start_dialogue():
	# 显示对话
	dialogue_index = 0
	display_next_dialogue()

func display_next_dialogue():
	if dialogue_index >= len(dialogues):
		# 对话结束后触发淡出动画
		start_fade_out()
		return
	
	# 新增最后一句标记
	is_last_dialogue = (dialogue_index == len(dialogues) - 1)
	
	var dialogue = dialogues[dialogue_index]
	$对话框UI/Control/对话框/角色名.text = dialogue["name"]
	$对话框UI/Control/角色头像.texture = load(dialogue["avatar"])
	
	# 播放打字音效
	$打字音效.play()  # 开始播放打字音效
	
	is_typing = true
	对话内容.text = ""
	
	# 创建打字动画
	current_tween = create_tween()
	for chr in dialogue["content"]:
		current_tween.tween_callback(func(): 对话内容.text += chr).set_delay(0.05)
	
	
	current_tween.tween_callback(func(): 
		is_typing = false
		already_finish=true
		$打字音效.stop() # 文字停止时立即停止打字音效
		
		if dialogue["name"] == "木小匠" and dialogue_index==0:  
			$木小匠.texture = load("res://preface/assets/木小匠拿书.png")  #书到了木小匠的手上
			$木小匠.scale = Vector2(0.75, 0.75)
			walking_finished=false #人物特写不准点击
			camera_animation_player.play("body")
			await camera_animation_player.animation_finished
			walking_finished=true
			$天工开物.visible=false
			
		
		# 判断是否是木小匠的第二句话
		if dialogue["name"] == "木小匠" and dialogue_index==2:  
			#$木小匠.texture = load("res://assets/木小匠拿书.png")  #书到了木小匠的手上
			#$木小匠.scale = Vector2(0.75, 0.75)
			# 播放镜头移动
			walking_finished=false #人物特写不准点击
			camera_animation_player.play("reset_camera")
			await camera_animation_player.animation_finished
			await get_tree().create_timer(0.5).timeout
			walking_finished=true
			#1.5秒后回到正中央
			camera_animation_player.play("back_camera")
			#await get_tree().create_timer(1.0).timeout
			await camera_animation_player.animation_finished
			
			
			## 自动跳转到下一句（新增）
		#if not is_last_dialogue:
			#await get_tree().create_timer(0.5).timeout
			#dialogue_index += 1
			#display_next_dialogue()
		#if is_last_dialogue:
			#await get_tree().create_timer(1.0).timeout
			#start_fade_out()

	)
	
# 开始转场
func start_fade_out():
	#隐藏对话框
	$"对话框UI".visible=false
	is_over=true
	# 再次播放俯视特写动画
	$CameraAnimationPlayer.play("book_closesese")
	await $CameraAnimationPlayer.animation_finished
	if get_tree():
		await get_tree().create_timer(1.0).timeout
	
	##视角变成木小匠
	#$CameraAnimationPlayer.play("body")
	#await $CameraAnimationPlayer.animation_finished
	#await get_tree().create_timer(1.0).timeout
	
	#视角变成眼睛
	$CameraAnimationPlayer.play("eyes")
	await $CameraAnimationPlayer.animation_finished
	#await get_tree().create_timer().timeout
	
	# 播放淡出动画
	#转场动画.play("淡出")
	#await 转场动画.animation_finished  # 等待淡出动画完成
	# 切换到下一个场景
	if ResourceLoader.exists("res://preface/scene/SpinBook.tscn"):
		var scene_tree=get_tree()
		if scene_tree:
			scene_tree.change_scene_to_file("res://preface/scene/SpinBook.tscn")  
	else:
		push_error("场景不存在！路径：res://preface/scene/SpinBook.tscn")
	
	## 播放淡入动画
	#转场动画.play("淡入")

func _input(event):
	if not walking_finished:  # 新增：走路未完成时屏蔽所有点击
		return
		
	if event is InputEventMouseButton and event.pressed and !is_over:
		if MouseClickLimit.can_click()and already_finish:
			#await get_tree().create_timer(1.0).timeout
			$点击音效.play()  # 播放点击音效
			already_finish=false
			if is_typing:
				# 如果正在打字，立即停止打字动画
				if current_tween:
					current_tween.kill()
				$打字音效.stop()
				is_typing = false
			#if is_last_dialogue:
				##if dialogue_index<18:
				#$对话框UI/对话框/对话内容.text = dialogues[dialogue_index]["content"]
				#await get_tree().create_timer(2.0).timeout
				#start_fade_out()
				#return

		# 判断是否是最后一句话
			if dialogue_index < len(dialogues) - 1:
				# 如果不是最后一句话，切换到下一句对话
				dialogue_index += 1
				display_next_dialogue()
			else:
				if dialogue_index<len(dialogues):
				# 如果是最后一句话，显示完整文本
					$对话框UI/Control/对话框/对话内容.text = dialogues[dialogue_index]["content"]
					await get_tree().create_timer(1.0).timeout
					start_fade_out()
			
