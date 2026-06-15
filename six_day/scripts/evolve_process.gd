extends Node2D
@export var insect_3:PackedScene
var insect_3_score:int =0
var count_insect_3:int =19
var is_game_over:bool=false
var is_game_over2:bool=false
@export var bucket1:PackedScene
@export var bucket2:PackedScene
var current_operation = "evolution"
@onready var before_tip_talk: Node2D = $before_tip_talk
@onready var control: Control = $CanvasLayer2/Control
# Called when the node enters the scene tree for the first time.
func game_over():
	if insect_3_score==count_insect_3:
		is_game_over=true

		#EvolveProcessGlobal.completed_operations.append(current_operation)
		#EvolveProcessGlobal.save_progress()  # 立即保存
		#show_feedback("操作已固化")    # 视觉反馈
#func show_feedback(text: String):
	#get_node("res://scenes/evolve_process.tscn").display(text)
#调试场景树节点
func print_scene_tree(node: Node, indent: String = ""):
	print(indent, node.name)
	for child in node.get_children():
		print_scene_tree(child, indent + "    ")
func _ready() -> void:
	get_tip()
	EvolveProcessGlobal.is_part_6=true
	if EvolveProcessGlobal.is_part_6:
		EvolveProcessGlobal.scene_number+=1
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	for i in range(1,20):
		get_node("range/circle"+str(i)+"/TextureRect2").add_to_group("light_high")

	if EvolveProcessGlobal.scene_number==2:
		scene_evolve()
	#mob = get_node("/root/insect_3")
	#if mob:
		#mob.connect("visibility_range", self.visibility_range())
		#mob.connect("invisibility_range",self.invisibility_range())
	#else:
		#push_warning("ClickHandler 未实例化")
	#var outline_line = create_dashed_capsule_outline($range/circle1/CollisionShape2D)
	#print_scene_tree(get_tree().root)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not is_game_over2:
		game_over2()
	if EvolveProcessGlobal.scene_number==1:
		scene_sling()
	if EvolveProcessGlobal.scene_number==2:
		if EvolveProcessGlobal.is_place_5:
			$Label.text="好蛹："+str(EvolveProcessGlobal.collect_count_well)
			$Label2.text="坏蛹："+str(EvolveProcessGlobal.collect_count_bad)		
func evolve_process():
	var all_insect_3 = get_tree().get_nodes_in_group("insect_3")
	# 遍历组内每个节点

	for node in all_insect_3:
		# 获取子节点
		var insect_sprite = node.get_node("insect_3")
		if insect_sprite is AnimatedSprite2D:
			if EvolveProcessGlobal.count_well<15:
				insect_sprite.animation = "process_well"  
				node.add_to_group("process_well")
				EvolveProcessGlobal.count_well+=1
			else:#有四个坏的蛹
				insect_sprite.animation = "process_bad"+str(randi_range(1,2))  
				node.add_to_group("process_bad")
				EvolveProcessGlobal.count_bad+=1
func visibility_range(insect_id:int):
	$range.visible=true
	#get_tree().call_group("light_high", "pulse_glow")#高亮
	print("insect_id:"+str(insect_id))
	
func invisibility_range(insect_id:int):
	$range.visible=false
	print("insect_id:"+str(insect_id))
#func get_capsule_points(radius: float, height: float, segments: int = 32) -> PackedVector2Array:
	#var points = PackedVector2Array()
#
	## 顶部半圆（180°-360°）
	#for i in 32:
		#var angle = deg_to_rad(180 + i * 5.625)  # 5.625 = 180/32
		#points.append(Vector2(radius * cos(angle), radius * sin(angle) - height/2))
#
	## 底部半圆（0°-180°）
	#for i in 32:
		#var angle = deg_to_rad(i * 5.625)
		#points.append(Vector2(radius * cos(angle), radius * sin(angle) + height/2))
#
	#points.append(points[0])
	#return points
#func create_dashed_capsule_outline(shape_node: CollisionShape2D) -> Line2D:
	#var line = Line2D.new()
#
	#line.texture = load("res://dash_texture.png")  # 基础虚线纹理（见下方说明）
	#line.texture_mode = Line2D.LINE_TEXTURE_TILE   # 必须的平铺模式
	#line.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED  # 启用重复[1](@ref)
#
	#line.width = 4.0
	#line.default_color = Color.BLACK
#
	#var capsule_shape = shape_node.shape as CapsuleShape2D
	#var local_points = get_capsule_points(capsule_shape.radius, capsule_shape.height)
	## 坐标转换
	#var global_transform = shape_node.global_transform
	#for i in local_points.size():
		#local_points[i] = global_transform * local_points[i]
	#line.points = local_points
#
	#add_child(line)
	#return line

func scene_sling():
	if EvolveProcessGlobal.is_place_5:
		$Label.text="需要挂到簇的壮蚕："+str(count_insect_3-insect_3_score)
func scene_evolve():
	$bucket.queue_free()
	$range.queue_free()

	EvolveProcessGlobal.is_bucket_input=false
	var bucket11=bucket1.instantiate()
	bucket11.global_position=Vector2(-1302.0,682.0)
	bucket11.scale=Vector2(0.7, 0.7)
	bucket11.add_to_group("bucket11")
	get_tree().current_scene.add_child(bucket11)
	var bucket22=bucket2.instantiate()	
	bucket22.global_position=Vector2(-1010.0,682.0)
	bucket22.scale=Vector2(0.7, 0.7)
	bucket22.add_to_group("bucket22")
	get_tree().current_scene.add_child(bucket22)
	for i in range(1,20):
		var position1=get_node("range/circle"+str(i)+"/CollisionShape2D").global_position
		var insect=EvolveProcessGlobal.load_scene_state(position1)
		#print(str(position1)+"chaonim ")
		if insect:
			var mob=insect_3.instantiate()
			mob.rotation =insect[1]	
			mob.global_position=position1	
			#print(mob.position)	
			get_tree().current_scene.add_child(mob)	
	print("现在开始展示化蛹过程^")
	evolve_process()
func the_first_scene_end():
	EvolveProcessGlobal.scene_number=2
	get_tree().change_scene_to_file("res://six_day/scene/part_6.tscn")
func get_tip():
	DialogManager.now_tip=$CanvasLayer2/Control
func _on_control_talk_before_next_tip() -> void:
	if before_tip_talk.dialog_groups[DialogManager.tip_count[control.tip_name]]:
		before_tip_talk.bk_start_talk(DialogManager.tip_count[control.tip_name])
	else:
		print("wuneirog")
func game_over2():
	if EvolveProcessGlobal.count_well==EvolveProcessGlobal.collect_count_well and EvolveProcessGlobal.count_bad==EvolveProcessGlobal.collect_count_bad:
		DialogManager.next_tip()
		print("end_game")	
		is_game_over2=true		

func _on_control_start_talk(name:String) -> void:
	print("jieshoudaol")
	var talk_items =get_tree().get_nodes_in_group("talk_item")
	print("talk_item:",talk_items)
	for i in talk_items:
		if i.talk_name==name:
				i.bk_start_talk() 
				print("start_insert_talk")
