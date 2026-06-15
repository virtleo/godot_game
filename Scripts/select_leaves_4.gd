extends Node2D
@onready var before_tip_talk: Node2D = $before_tip_talk
@onready var control: Control = $CanvasLayer2/Control
@export var bad_leaf :PackedScene
@export var well_leaf:PackedScene
var bad_score
var well_score
@export var count_leaves:int=15
var is_game_over:bool=false
# Called when the node enters the scene tree for the first time.
@export var item_data: Dictionary = {
	"name": "grape",
	"texture":"res://asset/sprites/Penny_05.png",
	"placeable": true
	}
func _ready() -> void:
	if TakeInteractSaver.is_placed_4 and not TakeInteractSaver.already_add_tip_4:
		produce_leaves_well()
		produce_leaves_bad() 
		print("生成好桑叶和坏桑叶")
	new_sence_play()
	set_process_input(true)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tip()
func new_sence_play():
	bad_score=0
	well_score=0
	#$backgound_music.play()
	$start_timer.start()
func sence_over():
	if bad_score ==count_leaves/3 and well_score==count_leaves:
		## 停止背景音乐
		#if $backgound_music.playing:
			#$backgound_music.stop()

		# 停止计时器
		if $start_timer.is_stopped() == false:
			$start_timer.stop()
		print("游戏结束")
		is_game_over=true
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:  
			if is_game_over:
				remove_well_leaves()
				if Inventory.selected_index!=0:
					Inventory.add_item(item_data)
				
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not is_game_over:
		sence_over()
	else:
		if !TakeInteractSaver.already_add_tip_4:
			DialogManager.next_tip()
			TakeInteractSaver.already_add_tip_4=true
		
func produce_leaves_well():
	for i in range(count_leaves):
			# 随机选择一个层（1 到 4）
		#var random_layer = randi() % 4 + 1  # 生成 1 到 4 的随机数
		#var layer_mask = 1 << (random_layer - 1)  # 转换为位掩码
		# 设置碰撞层


		var well_leaf_nodes=well_leaf.instantiate()
		#well_leaf_nodes.collision_layer = layer_mask
		well_leaf_nodes.position=Vector2(randf_range(-1050,-250),randf_range(-450,400))
		well_leaf_nodes.add_to_group("well_leaf")  # 加入分组
		well_leaf_nodes.rotation = randf_range(0, 2 * PI)  # 随机旋转角度（0 到 2π）
		get_tree().current_scene.add_child(well_leaf_nodes)	
func produce_leaves_bad():
	for i in range(count_leaves/3):
		var bad_leaf_nodes=bad_leaf.instantiate()
		#bad_leaf_nodes.collision_layer = layer_mask
		bad_leaf_nodes.add_to_group("bad_leaf")  # 加入分组
		bad_leaf_nodes.rotation = randf_range(0, 2 * PI)  # 随机旋转角度（0 到 2π）
		bad_leaf_nodes.position=Vector2(randf_range(-1050,-250),randf_range(-450,400))
		get_tree().current_scene.add_child(bad_leaf_nodes)
func remove_well_leaves():
	# 获取场景中的所有节点
	var children = get_tree().current_scene.get_children()
	for child in children:
	# 检查节点是否是 well_leaf
		if child.is_in_group("well_leaf"):  # 假设 well_leaf 节点加入了 "well_leaf" 组
			child.queue_free()  # 移除节点
	print("所有好叶子已移除")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.exited_area=true
func get_tip():
	DialogManager.now_tip=$CanvasLayer2/Control



func _on_fang_sangye_after_put_leaf() -> void:
	TakeInteractSaver.is_placed_4=true
func _on_control_talk_before_next_tip() -> void:
	if before_tip_talk.dialog_groups[DialogManager.tip_count[control.tip_name]]:
		before_tip_talk.bk_start_talk(DialogManager.tip_count[control.tip_name])
	else:
		print("wuneirog")
