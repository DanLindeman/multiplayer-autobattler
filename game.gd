extends CenterContainer

@onready var loadout_display = $PanelContainer/VBoxContainer/Loadout
@onready var battle_button = $PanelContainer/VBoxContainer/Battle
@onready var rock_button = $PanelContainer/VBoxContainer/Rock
@onready var paper_button = $PanelContainer/VBoxContainer/Paper
@onready var scissors_button = $PanelContainer/VBoxContainer/Scissors
@onready var card_scene :PackedScene = preload("res://card.tscn")
var battle_scene_path = "res://battle.tscn"
var my_loadout = []

func save_loadout():
	$HTTPRequest.request_completed.connect(_on_request_completed)
	$HTTPRequest.request("http://127.0.0.1:5000")

func _on_request_completed(result, response_code, headers, body):
	print(result, response_code, headers, body)
	var json = JSON.parse_string(body.get_string_from_utf8())
	print(json["name"])

func submit_battle():
	$HTTPRequest.request_completed.connect(_on_submit_battle_completed)
	var json = JSON.stringify(my_loadout)
	var headers = ["Content-Type: application/json"]
	var url = "http://127.0.0.1:5000/battle"
	$HTTPRequest.request(url, headers, HTTPClient.METHOD_POST, json)

func _on_submit_battle_completed(result, response_code, headers, body):
	var json = JSON.parse_string(body.get_string_from_utf8())
	print(json)
	Globals.game_results = json
	get_tree().change_scene_to_file(battle_scene_path)
	

func _process(_delta):
	match len(my_loadout):
		3:
			rock_button.disabled = true
			paper_button.disabled = true
			scissors_button.disabled = true
			battle_button.disabled = false
		_:
			rock_button.disabled = false
			paper_button.disabled = false
			scissors_button.disabled = false
			battle_button.disabled = true

func add_card(card_type):
	my_loadout.append(card_type)
	var card_temp = card_scene.instantiate()
	card_temp.type = card_type
	loadout_display.add_child(card_temp)

func _on_rock_pressed() -> void:
	add_card("rock")

func _on_paper_pressed() -> void:
	add_card("paper")

func _on_scissors_pressed() -> void:
	add_card("scissors")

func _on_battle_pressed() -> void:
	submit_battle()
	my_loadout = []
	for child in loadout_display.get_children():
		if child.get_class() != "Label":
			child.queue_free()
