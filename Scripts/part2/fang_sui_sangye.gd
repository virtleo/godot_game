extends Control
signal change_sprite
@export var accepted_type : String = "item"
@export var self_name:String
func _ready() -> void:
	self.mouse_filter=TakeInteractSaver.now_place_mouse_zone_2[self_name]
func _can_drop_data(_pos, data):
	# 验证是否可接受该类型
	return data["type"]==accepted_type

func _drop_data(_pos, data):
	change_sprite.emit()
	print("放置成功！", data)
	Inventory.remove_item(data['item_index'])
	data["source"].queue_free()  # 销毁原物品
	for i in TakeInteractSaver.special_place_zone:
			if self_name==i:#特定的节点放特定的东西
				DialogManager.next_tip()
	self.mouse_filter=Control.MOUSE_FILTER_IGNORE
	TakeInteractSaver.now_place_mouse_zone_2[self.self_name]=Control.MOUSE_FILTER_IGNORE
	#Game.into_plane("res://scene/main_game/part_2/zhenban_2.tscn")
