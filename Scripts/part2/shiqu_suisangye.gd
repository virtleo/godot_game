extends Button
signal change_sprite
@export var self_name:String
@export var item_data: Dictionary = {
	"name": "grape",
	"texture":"res://asset/sprites/Penny_05.png",
	"placeable": true
}
func _ready() -> void:
	self.mouse_filter=TakeInteractSaver.now_place_mouse_zone_2[self_name]
	


func _on_pressed() -> void:
	for i in TakeInteractSaver.special_place_zone:
			if self_name==i:#特定的节点放特定的东西
				DialogManager.next_tip()
	self.mouse_filter=Control.MOUSE_FILTER_IGNORE
	TakeInteractSaver.now_place_mouse_zone_2[self.self_name]=Control.MOUSE_FILTER_IGNORE
	if Inventory.selected_index!=0:
		Inventory.add_item(item_data)
		change_sprite.emit()
		DialogManager.next_tip()
	else:
		print("满了")
#func _input(event):
	#if event is InputEventMouseButton and event.pressed and self.mouse_filter==Control.MOUSE_FILTER_IGNORE :
			#print('拿了')
			#take_leaf.emit()
