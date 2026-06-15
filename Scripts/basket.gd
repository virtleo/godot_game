extends Area2D

var center: Vector2    # 圆心位置
var radius: float     # 圆半径
var label_well:String="basket"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var shape: CircleShape2D = $CollisionShape2D.shape
	radius = shape.radius
	center = $CollisionShape2D.global_position

# 判断点是否在圆内
func is_position_inside(pos: Vector2) -> bool:
	return pos.distance_squared_to(center) <= radius * radius
# 将位置限制在圆内
func clamp_position(pos: Vector2) -> Vector2:
	var direction = pos - center
	if direction.length() > radius:
		return center + direction.normalized() * radius
	return pos
func _on_body_entered(body: Node2D):
	if body is CharacterBody2D:
		if body.leaf_type=="well":
			if  not body.is_inter:
				body.is_inter=true
				body.area_ref = self  # 将当前区域传递给物体
			#$inter_timer.start()
			body.is_enter_area=true
			body.exclude_area_check=true
			#body.global_position=body.enter_position
func _on_area_entered(area: Area2D) -> void:
	if area is Area2D:
		area.area_ref=self
		area.is_inter_area=true
func _on_area_exited(area: Area2D) -> void:
	if area is Area2D:
		area.global_position=area.target_position
# 找到最近的边界点
func _find_safe_position(unsafe_pos: Vector2) -> Vector2:
	var direction = unsafe_pos - center
	if direction.length() > radius:
		return center + direction.normalized() * radius
	return unsafe_pos
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
