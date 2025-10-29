extends Node2D

# @onready var player_template : PackedScene = preload("res://Scenes/player.tscn")
@onready var terrain_template : PackedScene = preload("res://Scenes/generated_layer.tscn")
var player : CharacterBody2D
var terrain_template_width : int = 20
var tilemap_cell_size : int = 32

@export var spawning_window : int = 3 # keep this many generated tilemaps "alive"

var generated_terrain : Array[TileMapLayer] = []

func _ready() -> void:
	# player = player_template.instantiate()
	for i in range(0, spawning_window):
		var gen = terrain_template.instantiate()
		gen.spawn_ground(0.0 + i)
		if i == 0:
			pass
		else:
			gen.position.x = generated_terrain[i - 1].map_to_local(Vector2i(terrain_template_width, 0)).x - tilemap_cell_size * 0.5
		add_child(gen) 
		generated_terrain.append(gen)

func check_center():
	var player_x = player.position.x
	var mid_index = floor(spawning_window/2.0)
	for t in range(len(generated_terrain)):
		if generated_terrain[t].position.x <= player_x and player_x <= generated_terrain[t].map_to_local(Vector2i(terrain_template_width, 0)).x - tilemap_cell_size * 0.5:
			if t > mid_index:
				for z in range(0, t - mid_index):
					generated_terrain.pop_front().queue_free()
					var gen = terrain_template.instantiate()
					gen.spawn_ground(player_x + z)
					gen.position.x = generated_terrain[len(generated_terrain) - 2].map_to_local(Vector2i(terrain_template_width, 0)).x - tilemap_cell_size * 0.5
					add_child(gen)
					generated_terrain.append(gen)
			elif t < mid_index:
				for z in range(0, mid_index - t):
					generated_terrain.pop_back().queue_free()
					var gen = terrain_template.instantiate()
					gen.spawn_ground(player_x + z)
					gen.position.x = generated_terrain[len(generated_terrain) - 2].map_to_local(Vector2i(-terrain_template_width, 0)).x - tilemap_cell_size * 0.5
					add_child(gen)
					generated_terrain.push_front(gen)
