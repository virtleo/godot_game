extends TextureRect

# 延迟初始化材质（确保节点已就绪）
@onready var mat: CanvasItemMaterial = CanvasItemMaterial.new()

func _ready():
    # 设置材质属性
    material = mat
    mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD  # 叠加模式

# 控制发光动画
func pulse_glow():
    var tween = create_tween()
    tween.tween_property(self, "modulate", 
        Color(20.0, 20.0, 20.0, 1.0), 1.0).set_trans(Tween.TRANS_SINE)
