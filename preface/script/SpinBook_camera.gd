extends Camera2D

@export var book: Sprite2D
@export var margin_ratio: float = 1.15  # 边距系数（1.0=完全贴合）
@export var smooth_speed: float = 3.0  # 降低平滑速度
@export var zoom_speed: float = 0.8  # 缩放平滑度
@export var min_zoom: float = 2.7
@export var max_zoom: float = 6.0

# 使用缓动目标值代替直接修改limit
var target_limits := {
	"left": 0.0, "right": 0.0, 
	"top": 0.0, "bottom": 0.0
}
var current_zoom := Vector2.ONE

func _ready():
	if book == null:
		push_error("错误：未指定书本节点！")
		return
	
	current_zoom = Vector2(min_zoom, min_zoom)
	zoom = current_zoom
	_reset_camera_immediately()

func _process(delta):
	if book == null:
		return
	
	_update_target_values()
	_apply_smooth_movement(delta)

func _reset_camera_immediately():
	# 初始完全匹配书本（无过渡）
	var book_rect = _get_rotated_book_rect()
	var center = book_rect.get_center()
	var size = book_rect.size * margin_ratio
	
	target_limits = {
		"left": center.x - size.x/2,
		"right": center.x + size.x/2,
		"top": center.y - size.y/2,
		"bottom": center.y + size.y/2
	}
	_apply_limits()  # 直接应用不渐变

func _update_target_values():
	# 基于中心点的跟踪（更稳定）
	var book_rect = _get_rotated_book_rect()
	var center = book_rect.get_center()
	var base_size = max(book_rect.size.x, book_rect.size.y) * margin_ratio
	
	# 根据旋转角度动态调整
	var angle = fmod(book.rotation_degrees, 90.0)
	var zoom_factor = 1.0 + abs(sin(deg_to_rad(angle*2))) * (max_zoom/min_zoom - 1.0)
	var dynamic_size = base_size * zoom_factor
	
	target_limits = {
		"left": center.x - dynamic_size/2,
		"right": center.x + dynamic_size/2,
		"top": center.y - dynamic_size/2,
		"bottom": center.y + dynamic_size/2
	}
	
	# 更平滑的zoom控制
	var target_zoom = min_zoom + (max_zoom - min_zoom) * (zoom_factor - 1.0)
	current_zoom = current_zoom.lerp(Vector2(target_zoom, target_zoom), zoom_speed * get_process_delta_time())
	zoom = current_zoom

func _get_rotated_book_rect() -> Rect2:
	var transform = book.get_global_transform()
	var tex_size = book.texture.get_size() * book.scale
	var half_size = tex_size / 2.0
	
	var points = [
		transform * Vector2(-half_size.x, -half_size.y),
		transform * Vector2(half_size.x, -half_size.y),
		transform * Vector2(half_size.x, half_size.y),
		transform * Vector2(-half_size.x, half_size.y)
	]
	
	var min_pos = points[0]
	var max_pos = points[0]
	for p in points:
		min_pos.x = min(min_pos.x, p.x)
		min_pos.y = min(min_pos.y, p.y)
		max_pos.x = max(max_pos.x, p.x)
		max_pos.y = max(max_pos.y, p.y)
	
	return Rect2(min_pos, max_pos - min_pos)

func _apply_smooth_movement(delta):
	# 使用指数平滑（更自然的运动）
	var exp_smooth = 1.0 - pow(0.01, delta * smooth_speed)
	limit_left = lerp(limit_left, target_limits.left, exp_smooth)
	limit_right = lerp(limit_right, target_limits.right, exp_smooth)
	limit_top = lerp(limit_top, target_limits.top, exp_smooth)
	limit_bottom = lerp(limit_bottom, target_limits.bottom, exp_smooth)

func _apply_limits():
	limit_left = target_limits.left
	limit_right = target_limits.right
	limit_top = target_limits.top
	limit_bottom = target_limits.bottom
