extends CenterContainer

var game_scene_path = "res://game.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


#func _on_host_pressed() -> void:
	## Claim this instance as host
	#Lobby.create_game()
	##Lobby.load_game.rpc(game_scene_path)
	##get_tree().change_scene_to_file(game_scene_path)
#
#
#func _on_join_pressed() -> void:
	#Lobby.player_info = {"client": "Fun guy"}
	#Lobby.join_game()
	#await get_tree().create_timer(1).timeout
	#Lobby.load_game.rpc(game_scene_path)
	#get_tree().change_scene_to_file(game_scene_path)
