extends TextureRect#小游戏界面物品栏

var is_dragging = false
var original_position : Vector2

func _get_drag_data(position):
	var index = get_index()
	if index >= Inventory.items.size(): return
	
	var drag_preview = TextureRect.new()
	drag_preview.texture = texture
	drag_preview.modulate.a = 0.7
	set_drag_preview(drag_preview)
	
	return {
		"source": self,
		"item_index": index
	}

func _can_drop_data(position, data):
	return data is Dictionary and data.has("item_index")

func _drop_data(position, data):
	var from_index = data["item_index"]
	var to_index = get_index()
	Inventory.swap_items(from_index, to_index)
