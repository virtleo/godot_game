extends Node2D

var insect_3_score:int =0
var count_insect_3:int =19
var is_game_over:bool=false

# Called when the node enters the scene tree for the first time.
@onready var mob:Node
func game_over():
	if insect_3_score==count_insect_3:
		is_game_over=true
		print("现在开始展示化蛹过程^")
		evolve_process()
#调试场景树节点
func print_scene_tree(node: Node, indent: String = ""):
	print(indent, node.name)
	for child in node.get_children():
		print_scene_tree(child, indent + "    ")
func _ready() -> void:
	for i in range(1,20):
		get_node("range/circle"+str(i)+"/TextureRect2").add_to_group("light_high")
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
	if not is_game_over:
		game_over()
func evolve_process():
	var all_insect_3 = get_tree().get_nodes_in_group("insect_3")
    # 遍历组内每个节点
	for node in all_insect_3:
		# 获取子节点
		var insect_sprite = node.get_node("insect_3")
		if insect_sprite is AnimatedSprite2D:
			insect_sprite.animation = "process"  
func visibility_range(insect_id:int):
	$range.visible=true
	get_tree().call_group("light_high", "pulse_glow")
	print(insect_id)
func invisibility_range(insect_id:int):
	$range.visible=false
	print(insect_id)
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
