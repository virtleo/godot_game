extends Node
var is_buttons_active = true  # 控制按钮状态的全局开关

# 切换所有标记按钮的状态
func toggle_buttons():
	is_buttons_active = not is_buttons_active
	# 查找所有标记为 "toggle_button" 组的按钮
	var buttons = get_tree().get_nodes_in_group("toggle_button")
	for button in buttons:
		button.visible = is_buttons_active
		button.disabled = not is_buttons_active

# 强制设置按钮状态（可选扩展）
func set_buttons_state(active: bool):
	is_buttons_active = active
	var buttons = get_tree().get_nodes_in_group("toggle_button")
	for button in buttons:
		button.visible = active
		button.disabled = not active
func set_now_state():
	var buttons = get_tree().get_nodes_in_group("toggle_button")
	for button in buttons:
		button.visible = is_buttons_active
		button.disabled = not is_buttons_active
	
	
