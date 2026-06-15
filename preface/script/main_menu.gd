extends Node2D

func _ready():
	# 使用 Callable 对象连接按钮的 pressed 信号
	$ButtonContainer/TextileButton.connect("pressed", Callable(self, "_on_TextileButton_pressed"))
	$ButtonContainer/PlantingButton.connect("pressed", Callable(self, "_on_PlantingButton_pressed"))
	$ButtonContainer/JoineryButton.connect("pressed", Callable(self, "_on_JoineryButton_pressed"))
	# 连接导航按钮的 pressed 信号
	$NavButton/TNav.pressed.connect(_on_TNav_pressed)
	$NavButton/Pnav.pressed.connect(_on_PNav_pressed)
	$NavButton/JNav.pressed.connect(_on_JNav_pressed)
	# 连接返回按钮的信号
	$DetailPage/BackButton.pressed.connect(_on_BackButton_pressed)
	
func _on_TextileButton_pressed():
	print("欢迎来到纺织的世界！")
	# 隐藏所有按钮
	$ButtonContainer.hide()

func _on_PlantingButton_pressed():
	print("敬请期待哟！")

func _on_JoineryButton_pressed():
	print("敬请期待哟！")

func _on_TNav_pressed():
	print("进入纺织知识详情页")
	$DetailPage.show_detail_page("纺织直通车")

func _on_PNav_pressed():
	print("进入种植知识详情页")
	$DetailPage.show_detail_page("种植直通车")

func _on_JNav_pressed():
	print("进入榫卯知识详情页")
	$DetailPage.show_detail_page("榫卯直通车")

func show_detail_page(category):
	# 设置详情页内容
	$DetailPage/DetailContent.clear()
	match category:
		"纺织直通车":
			$DetailPage/DetailContent.add_item("丝绸制作", "丝绸的制作工艺详解。", "《天工开物》记载：丝绸的制作分为养蚕、缫丝、织造三个步骤。养蚕需精选桑叶，缫丝则要掌握火候，织造更是讲究技巧。")
			$DetailPage/DetailContent.add_item("纺织工具", "介绍古代纺织工具的使用方法。", "《天工开物》中提到：古代纺织工具包括纺车、织布机、梭子等。纺车用于纺线，织布机用于织布，梭子则在织布过程中穿梭引线。")
		"种植直通车":
			$DetailPage/DetailContent.add_item("水稻种植", "水稻的种植技术与历史。", "《天工开物》记载：水稻种植分为选种、育苗、插秧、收割四个步骤。选种要挑选饱满的种子，育苗需保证适宜的温湿度，插秧要均匀分布，收割则要把握时机。")
			$DetailPage/DetailContent.add_item("农具介绍", "古代农具的种类与用途。", "《天工开物》中提到：古代农具包括锄头、镰刀、犁等。锄头用于除草，镰刀用于收割，犁则用于翻土。")
		"榫卯直通车":
			$DetailPage/DetailContent.add_item("榫卯结构", "榫卯结构的原理与应用。", "《天工开物》记载：榫卯结构是一种传统的木工连接方式，不用钉子，依靠木头之间的凹凸结构相互咬合。")
			$DetailPage/DetailContent.add_item("木工工具", "古代木工工具的使用方法。", "《天工开物》中提到：古代木工工具包括锯子、刨子、凿子等。锯子用于切割木材，刨子用于平整木板，凿子则用于雕刻榫卯结构。")
	# 播放侧滑动画
	$SlideAnimation.play("SlideIn")

func add_item(title: String, description: String, detail: String):
	# 创建条目卡片
	var panel = Panel.new()
	var title_label = Label.new()
	var desc_label = Label.new()

	title_label.text = title
	desc_label.text = description

	panel.add_child(title_label)
	panel.add_child(desc_label)
	$DetailPage/DetailContent.add_child(panel)

	# 为 panel 添加点击事件
	panel.gui_input.connect(_on_panel_gui_input.bind(detail))

func _on_panel_gui_input(event: InputEvent, detail: String):
	if event is InputEventMouseButton and event.pressed:
		# 更新详细内容
		$DetailPage/DetailText.text = detail

func _on_BackButton_pressed():
	# 返回主界面
	get_parent().get_node("SlideAnimation").play_backwards("SlideIn")
