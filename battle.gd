extends CenterContainer

var results
var game_scene_path = "res://game.tscn"
@onready var grid = $PanelContainer/HBoxContainer/GridContainer

@onready var card_scene :PackedScene = preload("res://card.tscn")
@onready var win :PackedScene = preload("res://win.tscn")
@onready var lose :PackedScene = preload("res://lose.tscn")
@onready var tie :PackedScene = preload("res://tie.tscn")

func _ready() -> void:
	results = Globals.game_results
	var my_loadout = results["my_loadout"]
	var opponent_loadout = results["opponent_loadout"]
	var my_match_results = results["my_match_results"]
	
	for x in range(3):
		var card_temp = card_scene.instantiate()
		card_temp.type = my_loadout[x]
		grid.add_child(card_temp)

		var round_res
		match my_match_results[x]:
			"win": round_res = win.instantiate()
			"loss": round_res = lose.instantiate()
			"tie": round_res = tie.instantiate()
		grid.add_child(round_res)
		
		var oppo_card_temp = card_scene.instantiate()
		oppo_card_temp.type = opponent_loadout[x]
		grid.add_child(oppo_card_temp)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	Globals.game_results = {}
	get_tree().change_scene_to_file(game_scene_path)
