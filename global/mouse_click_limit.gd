extends Node
var last_click_time = 0
@export var click_cooldown = 0.5  # 默认0.5秒，可在编辑器调整

func can_click():
	var current_time = Time.get_ticks_msec()
	var cooldown_ms = click_cooldown * 1000
	
	if current_time - last_click_time >= cooldown_ms:
		last_click_time = current_time
		return true
	return false
