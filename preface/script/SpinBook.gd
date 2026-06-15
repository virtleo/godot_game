extends Node2D

# 节点引用
@onready var camera = $Camera
@onready var camera_animation = $Camera/CameraAnimation
@onready var 打字音效 = $音效  
@onready var 文字提示 = $结尾文字  

# 动画参数
const 提示文字 = "天工开物"
var index = 0

func _ready():
	# 初始化文字提示
	文字提示.text = ""
	文字提示.modulate = Color(1, 1, 1, 0) # 初始透明
	
	# 连接信号
	camera_animation.animation_finished.connect(_on_CameraAnimation_animation_finished)
	start_zoom_animation()

func _on_CameraAnimation_animation_finished(anim_name: String):
	# 先显示打字效果再切换场景
	#显示打字效果()
	switch_to_main_scene()
	#await get_tree().create_timer(提示文字.length() * 0.3 * 2 + 1.0).timeout

func start_zoom_animation():
	$漩涡.play()
	camera_animation.play("move")
	$Book/AnimationPlayer.play("new_animation")
	await camera_animation.animation_finished
	#await get_tree().create_timer(0.5).timeout #音效延长0.5秒
	$漩涡.stop()

func switch_to_main_scene():
	if ResourceLoader.exists("res://preface/scene/Move_to_canshi.tscn"):
		get_tree().change_scene_to_file("res://preface/scene/Move_to_canshi.tscn")  
	else:
		push_error("场景不存在！路径：res://preface/scene/Move_to_canshi.tscn")

func 显示打字效果():
	# 淡入文字
	var tween = create_tween()
	tween.tween_property(文字提示, "modulate:a", 1.0, 0.5)
	await tween.finished
	await get_tree().create_timer(0.65).timeout  #等待再开始打字
	# 打字机效果
	for i in 提示文字.length():
		打字音效.play()
		文字提示.text += 提示文字[i]
		await get_tree().create_timer(0.7).timeout
	
	打字音效.stop()
	
	await get_tree().create_timer(0.8).timeout #停留1秒再变化
	
	# === 高亮金色闪烁效果 ===
	# 1. 先变成金色
	文字提示.add_theme_color_override("font_color", Color.WHITE)
	
	# 2. 添加发光效果（通过缩放+颜色脉冲）
	var highlight_tween = create_tween().set_loops(1) # 闪烁1次
	highlight_tween.set_trans(Tween.TRANS_SINE)  # 使用平滑的缓动曲线
	
	# 同步进行放大和颜色渐变（关键修改点）
	highlight_tween.tween_property(文字提示, "scale", Vector2(1.1, 1.1), 1.2)
	highlight_tween.parallel().tween_property(文字提示, "modulate", Color.WHITE, 1.2) # 渐变到金色
	
	highlight_tween.tween_property(文字提示, "scale", Vector2(0.9, 0.9), 1.2) # 缩回
	highlight_tween.parallel().tween_property(文字提示, "modulate", Color.WHITE, 1.2) # 恢复金色
	await highlight_tween.finished
	#最终保持金色+轻微发光
	文字提示.add_theme_color_override("font_outline_color", Color.GOLD) # 描边发光
	文字提示.add_theme_constant_override("outline_size", 1) # 描边大小
	 
	
	await get_tree().create_timer(1.5).timeout  # 新增的1秒等待
	$转场遮罩/转场动画.play("fade_out")
	await $转场遮罩/转场动画.animation_finished
	switch_to_main_scene()

	
