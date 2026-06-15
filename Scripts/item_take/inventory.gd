extends Node2D

signal inventory_updated
signal selection_changed
signal interaction_mode_changed(mode)  # 新增交互模式信号
enum InteractionMode {GAME, PLANE}  # 两种交互模式
var current_mode = InteractionMode.GAME
var max_item_num =1
var items = []          # 存储物品数据
var selected_index = -1 # 当前选中物品索引
var dragged_item : Dictionary = {}  #被拖动的物品
# 切换场景时调用
var collected_items := [] #被拾取的物品放这里放名字吧
func set_interaction_mode(mode):
	current_mode = mode
	emit_signal("interaction_mode_changed", mode)
func add_item(item_data):
	items.append(item_data)
	collected_items.append(item_data["name"])
	if selected_index == -1:
		selected_index = 0
	emit_signal("inventory_updated")
	emit_signal("selection_changed", selected_index)
func is_item_collected(name:String)->bool:
	return collected_items.has(name)
func remove_item(index):
	if index < items.size():
		items.remove_at(index)
		selected_index = clamp(selected_index, 0, items.size()-1)
		emit_signal("inventory_updated")
		emit_signal("selection_changed", selected_index)

func change_selection(delta):#选择物品
	if items.is_empty(): return
	var new_index = wrapi(selected_index + delta, 0, items.size())
	if new_index != selected_index:
		selected_index = new_index
		emit_signal("selection_changed", selected_index)
#拖拽相关方法
func start_drag(item_index):
	if item_index < items.size():
		dragged_item = items[item_index]
		items.remove_at(item_index)
		emit_signal("inventory_updated")

func complete_drag(success: bool):
	if success:
		emit_signal("inventory_updated")
	else:
		items.append(dragged_item)
		emit_signal("inventory_updated")
	dragged_item = {}
func change_place_zone(zone_sprite:AnimatedSprite2D,sprite_name:String):
	print("change_zone")
	zone_sprite.play(sprite_name)
	
