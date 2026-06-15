# InventoryUI.gd
extends CanvasLayer

@onready var slots_container = $Panel/SlotsContainer
@onready var _0: TextureRect = $"Panel/SlotsContainer/0"

func _ready():
	# 动态生成物品栏格子
	#for i in Inventory.max_item_num:
		#var slot = preload("res://scene/daoju_slot.tscn").instantiate()
		#slot.slot_index = i
		#slots_container.add_child(slot)
		#slot.size_flags_horizontal=Control.SIZE_EXPAND_FILL
		#slot.size_flags_vertical=Control.SIZE_EXPAND_FILL
		#print("add a slot")
	
	Inventory.connect("inventory_updated", update_ui)
	update_ui()

func update_ui():
	for slot in slots_container.get_children():
		slot.update_slot()
