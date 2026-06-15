extends TextureRect

@export var slot_index: int = 0
@onready var highlight = $Highlight
@onready var item: TextureRect = $item
var is_draggable : bool = false
var is_in :bool =true
@onready var drag_item: Area2D = $DragItem

func _ready():
	Inventory.connect("interaction_mode_changed", _on_mode_changed)
	Inventory.connect("inventory_updated", update_slot)
	Inventory.connect("selection_changed", update_highlight)
	update_slot()
	mouse_filter=Control.MOUSE_FILTER_PASS
func update_slot():
	if slot_index < Inventory.items.size():#物品栏还没满
		item.texture = load(Inventory.items[slot_index]["texture"])
		item.item_name=Inventory.items[slot_index]["name"]
	else:
		item.texture = null
		item.item_name="null"

func update_highlight(index):
	highlight.visible = (slot_index == index)
func _on_mode_changed(new_mode):
	is_draggable = (new_mode == Inventory.InteractionMode.PLANE)
		
func reset_position():
	global_position = item.start_position
	is_draggable = false
