extends TextureRect

var is_dragging := false
var drag_offset : Vector2
var start_position : Vector2
var slot_index:int
@onready var daoju_slot: TextureRect = $".."

var item_name :String
# 开始拖拽时触发
func _get_drag_data(_position):
	# 创建拖拽预览
	var preview = TextureRect.new()
	preview.texture = texture
	preview.modulate.a = 0.7
	preview.set_expand_mode(5)
	set_drag_preview(preview)
	is_dragging = true
	start_position = global_position
	slot_index=daoju_slot.slot_index
	# 返回拖拽数据（可自定义）
	return {"type": item_name, "source": self,"item_index":slot_index}
# 处理拖拽过程中的移动
#func _input(event):
	#if is_dragging and event is InputEventMouseMotion:
			#global_position = get_global_mouse_position() - drag_offset

# 拖拽结束处理
func _notification(what):
	if what == NOTIFICATION_DRAG_END and !is_dragging:
		print("drag_end")
		reset_position()

func reset_position():
	global_position = start_position
	is_dragging = false
