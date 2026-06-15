extends Node2D

func _ready():
	$bgm.play()
	# 获取所有按钮
	var start_btn = $UI/ButtonContainer/StartButton
	var continue_btn = $UI/ButtonContainer/ContinueButton
	var exit_btn = $UI/ButtonContainer/ExitButton
	
	# 连接信号
	start_btn.pressed.connect(_on_start_pressed)
	continue_btn.pressed.connect(_on_continue_pressed)
	exit_btn.pressed.connect(_on_exit_pressed)
	
	## 禁用没有存档时的继续按钮
	#continue_btn.disabled = !_has_save_file()
	# 仅修改功能不禁用按钮
	if !_has_save_file():
		continue_btn.tooltip_text = "暂无存档"
		continue_btn.mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN

# 简易存档检测（不需要额外脚本）
func _has_save_file() -> bool:
	return FileAccess.file_exists("user://savegame.save")

#func _play_sound():
	#if $ButtonSound :
		#$ButtonSound.play()

func _on_start_pressed():
	$ButtonSound.play()
	await get_tree().create_timer(0.4).timeout
	if ResourceLoader.exists("res://preface/scene/Xuzhang.tscn"):
		get_tree().change_scene_to_file("res://preface/scene/Xuzhang.tscn")  
	else:
		push_error("场景不存在！路径：res://preface/scene/Xuzhang.tscn")

func _on_continue_pressed():
	$ButtonSound.play()
	await get_tree().create_timer(0.4).timeout
	print("加载存档功能需自行实现")  # 替换为您的存档加载逻辑
	#if ResourceLoader.exists("res://scene/Xuzhang.tscn"):
		#get_tree().change_scene_to_file("res://scene/Xuzhang.tscn")  
	#else:
		#push_error("场景不存在！路径：res://scene/Xuzhang.tscn")

func _on_exit_pressed():
	$ButtonSound.play()
	await get_tree().create_timer(0.4).timeout  # 等待音效播放
	get_tree().quit()


func _on_help_button_pressed() -> void:
	Game.into_plane("res://scene/help_menu_biaoti/help_menu.tscn") # Replace with function body.
