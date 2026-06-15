extends Area2D
@onready var sprite_2d: Sprite2D = $"../Sprite2D"
signal after_take
@export var item_data: Dictionary = {
	"name": "grape",
	"texture":"res://asset/sprites/Penny_05.png",
	"placeable": true
}
func _ready():
	# 场景加载时检查是否已被拾取
	if Inventory.is_item_collected(item_data["name"]):
		queue_free() 
		sprite_2d.visible=false
		print("已拾取的物品自动销毁") # 已拾取的物品自动销毁
func _on_body_entered(body):
	if body.is_in_group("Player"):
		# 显示拾取提示
		if TakeInteractSaver.can_take[item_data["name"]]:
			$PickupPrompt.visible=true
			print("can_take")

func _on_body_exited(body):
	if body.is_in_group("Player"):
		$PickupPrompt.visible=false

func pickup():
	if TakeInteractSaver.can_take[item_data["name"]]:
		if Inventory.selected_index!=0:
			Inventory.collected_items.append(item_data["name"])
			print(Inventory.collected_items)
			Inventory.add_item(item_data)
			sprite_2d.visible=false
			after_take.emit()
			queue_free()
		else:
			print("满了")
		
