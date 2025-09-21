extends Node3D

@onready var playerSpawn = $PlayerSpawnPos
@export var Player = preload("res://scenes/player/player.tscn")

var player

func _ready():
	_spawn_player()
	$Goal.connect("reach_goal", reach_goal)
	$"Spike-block-wide".connect("touch_spike", spike_death)
	$"Spike-block".connect("touch_spike", spike_death)
	$"Trap-spikes-large".connect("touch_spike", spike_death)
	$"Trap-spikes".connect("touch_spike", spike_death)

#func _physics_process(delta):

func _spawn_player():
	player = Player.instantiate()
	add_child(player)
	player.global_position = playerSpawn.global_position


func _on_static_body_3d_body_entered(body):
	player.queue_free()
	_spawn_player()

func spike_death():
	player.queue_free()
	_spawn_player()

func reach_goal():
	print("GOAL")


func _on_game_timer_timeout():
	print("Game Over")
