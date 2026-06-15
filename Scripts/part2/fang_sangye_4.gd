extends Control
@export var accepted_type : String = "item"
@export var self_name:String
signal after_put_leaf
func _ready() -> void:
	self.mouse_filter=Control.MOUSE_FILTER_STOP
func _can_drop_data(_pos, data):
	# 验证是否可接受该类型
	return data["type"]==accepted_type

func _drop_data(_pos, data):
	after_put_leaf.emit()
	print("放置成功！", data)
	Inventory.remove_item(data['item_index'])
	self.mouse_filter=Control.MOUSE_FILTER_IGNORE
	data["source"].queue_free()  # 销毁原物品
	for i in TakeInteractSaver.special_place_zone:
			if self_name==i:#特定的节点放特定的东西
				DialogManager.next_tip()
	Game.into_plane("res://scenes/select_leaves_4.tscn")
	
