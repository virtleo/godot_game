extends VBoxContainer

@export var hover_scale := 1.1
@export var animation_duration := 0.2

func _ready():
	# 确保按钮居中
	alignment = BoxContainer.ALIGNMENT_CENTER
	
	# 为所有按钮添加悬停效果
	for button in get_children():
		if button is Button:
			button.mouse_entered.connect(_on_button_hover.bind(button))
			button.mouse_exited.connect(_on_button_unhover.bind(button))

func _on_button_hover(button: Button):
	var tween = create_tween().set_parallel(true)
	tween.tween_property(button, "scale", Vector2(hover_scale, hover_scale), animation_duration)
	tween.tween_property(button, "modulate", Color(1, 1, 0), animation_duration) # 黄色高亮

func _on_button_unhover(button: Button):
	var tween = create_tween().set_parallel(true)
	tween.tween_property(button, "scale", Vector2.ONE, animation_duration)
	tween.tween_property(button, "modulate", Color.WHITE, animation_duration)
