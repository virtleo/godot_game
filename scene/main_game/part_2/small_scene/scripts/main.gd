extends Node


@export var mob_scene: PackedScene
var score
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#new_game() # Replace with function body.
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func game_over():
	$scoretime.stop()
	$mobtime.stop()
	$music.stop()
	$death.play()
	$HUD.show_game_over()
func new_game():
	score = 0
	#$player.start($startposition.position)
	$starttime.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	get_tree().call_group("mobs","queue_free")
	$music.play()
func _on_score_timer_timeout():
	score += 1
	print(score)
	$HUD.update_score(score)
func _on_start_timer_timeout():
	$mobtime.start()
	$scoretime.start()
	$HUD.update_score(score)


func _on_mob_timer_timeout() -> void:

	var mob=mob_scene.instantiate()
	var mob_spawn_location =$Path2D/PathFollow2D
	mob_spawn_location.progress_ratio = randf()

	# Set the mob's position to the random location.
	mob.position = mob_spawn_location.position

	# Set the mob's direction perpendicular to the path direction.
	var direction = mob_spawn_location.rotation

	# Add some randomness to the direction.
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	# Choose the velocity for the mob.
	var velocity = Vector2( 0.0,randf_range(1.0, 1.0))
	mob.linear_velocity = velocity.rotated(direction)
	mob.get_node("AnimatedSprite2D").animation = "walk"
	if velocity.y < 0:
		mob.get_node("AnimatedSprite2D").flip_v = false
	else:
		mob.get_node("AnimatedSprite2D").flip_v = true
	print("生成位置：", mob_spawn_location.position)
	print("生成方向：", direction)
	print("生成速度：", velocity)
	# Spawn the mob by adding it to the Main scene.
	add_child(mob)
