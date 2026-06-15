extends Area2D
var target_position: Vector2
@onready var item: TextureRect = $item
var area_ref: Area2D = null  # 用于存储 Area2D 的引用
var is_selected: bool = false  # 是否被选中
func _process(delta: float) -> void:
	if is_selected:
		self.global_position = get_global_mouse_position()  # 让叶子跟随鼠标
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT :  # 左键点击
			if event.pressed:
				if  _is_mouse_over():  # 检测鼠标是否点到了叶子
					is_selected = true
					print("is_selected",is_selected)
			else:
				is_selected = false  # 鼠标抬起，停止移动
				print("is_selected",is_selected)

func _is_mouse_over() -> bool:
	var mouse_pos = get_global_mouse_position()
	return global_position.distance_to(mouse_pos) < 50 

#
