extends Node

func _ready():
	var theme = Theme.new()
	
	# 设置字体（替换为你的字体路径）
	var font = load("res://preface/assets/俐方体11号（Cubic11）.ttf").duplicate()
	#font.size = 46  # 直接设置字体对象的基础大小
	theme.set_font("font", "Button", font)
	
	# 默认样式
	var normal_style = StyleBoxFlat.new()
	normal_style.bg_color = Color(0.2, 0.2, 0.2, 0.7)
	normal_style.set_corner_radius_all(20)
	theme.set_stylebox("normal", "Button", normal_style)
	
	# 悬停样式
	var hover_style = normal_style.duplicate()
	hover_style.bg_color = Color(0.3, 0.3, 0.3, 0.9)
	theme.set_stylebox("hover", "Button", hover_style)
	
	# 字体颜色
	theme.set_color("font_color", "Button", Color(1, 1,1))
	theme.set_color("font_hover_color", "Button", Color(1, 1, 0))
	
	# 字体大小
	theme.set_font_size("font_size", "Button", 35)
	theme.set_font_size("font_hover_size", "Button", 40)
	
	#字体描边
	theme.set_color("font_outline_color", "Button", Color.WHITE)  # 描边颜色
	theme.set_constant("outline_size", "Button", 5)  # 描边大小
	
	ResourceSaver.save(theme, "res://preface/tres/button_theme.tres")
	queue_free() # 自动删除临时节点
