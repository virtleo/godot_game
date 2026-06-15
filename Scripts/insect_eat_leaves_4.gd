extends Node2D
@onready var before_tip_talk: Node2D = $before_tip_talk
@onready var control: Control = $CanvasLayer2/Control
@export var bad_leaf :PackedScene
@export var well_leaf:PackedScene
@export var insect_well:PackedScene
@export var insect_unwell:PackedScene
@export var bucket_scene:PackedScene
var count_leaves:int =100
var count_insects:int =3
var pi=PI
var count_insect_unwell:int =0#unwell的数量
var insect_unwell_score:int =0#已收集的unwell的数量
var is_game_over:bool=false
var scene_number:int=3
var path1="Camera2D/Path2D/PathFollow2D"
var path2="Camera2D/Path2D2/PathFollow2D"
var have_leaves:bool=false
@export var item_data: Dictionary = {
	"name": "grape",
	"texture":"res://asset/sprites/Penny_05.png",
	"placeable": true
	}
#var last_play_time: float = 0.0
#const MIN_PLAY_INTERVAL: float = 0.5  # 最小播放间隔（秒）
#
#func play_eat_sound(audio_player: AudioStreamPlayer) -> void:
	#var current_time = Time.get_ticks_msec() / 1000.0
	#if current_time - last_play_time >= MIN_PLAY_INTERVAL:
		#last_play_time = current_time
		#audio_player.pitch_scale = randf_range(0.7, 1.0)  # 随机变速
		#audio_player.play()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process_input(true)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tip()
	if scene_number==1:
		insect_1()
	elif scene_number==2:
		insect_2()
	elif scene_number==3:
		insect_3()
func new_sence_play():
	insect_unwell_score=0
func game_over():
	if count_insect_unwell==insect_unwell_score:
		print("game_over")
		is_game_over=true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not is_game_over:
		game_over()
	if have_leaves:
		insect_eat_voice()
	if scene_number==2:
		bad_insect_show()
func produce_leaves_well(odd:float):
	var center = Vector2(0, 0)  # 圆心坐标
	var radius = 620  # 圆的半径

	for i in range(count_leaves*odd):
		var well_leaf_nodes = well_leaf.instantiate()

	# 使用极坐标公式生成随机点
		var r = radius * sqrt(randf())  # 随机半径
		var theta = randf_range(0, 2 * PI)  # 随机角度
		well_leaf_nodes.position = center + Vector2(r * cos(theta), r * sin(theta))
		# 随机生成旋转角度
		well_leaf_nodes.rotation = randf_range(0, 2 * PI)  # 随机旋转角度（0 到 2π）
		well_leaf_nodes.add_to_group("well_leaf")  # 加入分组
		get_tree().current_scene.add_child(well_leaf_nodes)
#func produce_leaves_bad():
	#for i in range(count_leaves):
		#var bad_leaf_nodes=bad_leaf.instantiate()
		##bad_leaf_nodes.collision_layer = layer_mask
		#bad_leaf_nodes.add_to_group("bad_leaf")  # 加入分组
		#bad_leaf_nodes.position=Vector2(randf_range(-616,705),randf_range(-620,620))
		#get_tree().current_scene.add_child(bad_leaf_nodes)
func produce_insects_well(path,pi,label):
	for i in range(count_insects):
		var mob = insect_well.instantiate()
		var animated=mob.get_node("AnimatedSprite2D")
		animated.animation=label
		animated.play()
		var mob_spawn_location = path
		mob_spawn_location.progress_ratio = randf()
		mob.global_position = mob_spawn_location.global_position

		# 方向修正
		var base_rotation = mob_spawn_location.rotation
		var final_rotation = base_rotation + randf_range(-PI/4, PI/4)+pi
		mob.rotation = final_rotation

		# 移动向量修正
		var speed = randf_range(5.0, 5.0)
		var move_direction = Vector2(0, -1).rotated(final_rotation) 

		# 存储参数
		mob.set_meta("move_speed", speed)
		mob.set_meta("move_direction", move_direction)
		#mob.z_index = randi_range(3, 4)  # 生成 2-4 的整数
		add_child(mob)
func produce_insects_unwell(path,pi):
	for i in range(count_insects/4):
		var mob = insect_unwell.instantiate() 
		var mob_spawn_location = path
		mob_spawn_location.progress_ratio = randf()
		mob.global_position = mob_spawn_location.global_position

		# 方向修正
		var base_rotation = mob_spawn_location.rotation
		var final_rotation = base_rotation + randf_range(-PI/4, PI/4)+pi
		mob.rotation = final_rotation

		# 移动向量修正
		var speed = randf_range(5.0, 5.0)
		var move_direction = Vector2(0, -1).rotated(final_rotation) 

		# 存储参数
		mob.set_meta("move_speed", speed)
		mob.set_meta("move_direction", move_direction)
		mob.z_index = randi_range(2, 4)  # 生成 2-4 的整数
		add_child(mob)
func insect_eat_voice():
	if not $eat.playing:
		$eat.pitch_scale = 0.8  # 播放速度调整为 80%（数值越小越慢）
		#await get_tree().create_timer(2.0).timeout
		$eat.play()
func creat_bucket():
	var bucket=bucket_scene.instantiate()
	bucket.position=Vector2(1129,581)
	get_tree().current_scene.add_child(bucket)	
func bad_insect_show():
	$Label.text="生病的蚕虫："+str(count_insect_unwell-insect_unwell_score)
	$Label.visible=true
func insect_2():
	creat_bucket()
	have_leaves=true
	produce_leaves_well(1)
	#produce_leaves_bad()
	for i in range(4):
		if i%2==0:
			produce_insects_well(get_node(path1),pi,"insect_2")
			produce_insects_unwell(get_node(path1),pi)
			#produce_insects_well(get_node(path2),pi)
			#produce_insects_unwell(get_node(path2),pi)
		else:
			produce_insects_well(get_node(path1),-pi,"insect_2")
			produce_insects_unwell(get_node(path1),-pi)
			#produce_insects_well(get_node(path2),-pi)
			#produce_insects_unwell(get_node(path2),-pi)
		count_insect_unwell+=count_insects/4
	new_sence_play()
func insect_1():
	#$TextureRect.visible=true
	#have_leaves=true
	for i in range(4):
		if i%2==0:
			produce_insects_well(get_node(path1),pi,"insect_1")
		else:
			produce_insects_well(get_node(path1),-pi,"insect_1")
func insect_3():
	have_leaves=true
	#produce_leaves_well(1)
	if !TakeInteractSaver.can_is_take:
		for i in range(4):
			if i%2==0:
				produce_insects_well(get_node(path1),pi,"insect_3")
			else:
				produce_insects_well(get_node(path1),-pi,"insect_3")
func get_tip():
	DialogManager.now_tip=$CanvasLayer2/Control

func _on_control_start_talk(name:String) -> void:
	print("jieshoudaol")
	var talk_items =get_tree().get_nodes_in_group("talk_item")
	print("talk_item:",talk_items)
	for i in talk_items:
		if i.talk_name==name:
				i.bk_start_talk() 
				print("start_insert_talk")
func _on_control_talk_before_next_tip() -> void:
	if before_tip_talk.dialog_groups[DialogManager.tip_count[control.tip_name]]:
		before_tip_talk.bk_start_talk(DialogManager.tip_count[control.tip_name])
	else:
		print("wuneirog")	
func delete_insect_3():
	var insect_well= get_tree().get_nodes_in_group("insect_well")
	for node in insect_well:
		node.queue_free()
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:  
			if TakeInteractSaver.can_cantake:
				if Inventory.selected_index!=0:
					Inventory.add_item(item_data)
					delete_insect_3()
					TakeInteractSaver.can_is_take=true
