extends Node

@export var enemy_scene: PackedScene
var score

func game_over() -> void:
	$HUD.show_game_over()
	$ScoreTimer.stop()
	$EnemyTimer.stop()
	$StartTimer.stop()
	$SFX.play()
	$Music.stop()

func new_game():
	score = 0
	$Player.get_node("CollisionShape2D").set_deferred("disabled", false)
	$StartTimer.start()
	$Player.position = $StartPosition.position
	$Player.show()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	get_tree().call_group("enemies", "queue_free")
	$Music.play()
	
func _on_start_timer_timeout() -> void:
	$EnemyTimer.start()
	$ScoreTimer.start()

func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)

func _on_enemy_timer_timeout() -> void:
	var enemy = enemy_scene.instantiate()
	
	var enemy_spawn_location = $EnemyPath/EnemySpawnLocation
	enemy_spawn_location.progress_ratio = randf()
	enemy.position = enemy_spawn_location.position
	
	var direction = enemy_spawn_location.rotation + PI / 2
	direction += randf_range(-PI / 4, PI / 4)
	enemy.rotation = direction
	
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	enemy.linear_velocity = velocity.rotated(direction)
	
	add_child(enemy)
