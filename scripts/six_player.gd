extends Game

# Fixed 6-player variant of Game; see two_player.gd for the shared pattern this follows.
func _ready():
	NUM_PLAYERS = 6
	initialize_arrays()
	if SaveLoad.loading:
		# Resuming from a save: readied still needs seeding before load_game() overwrites
		# the rest of the player state from SaveLoad.save_contents.
		readied = {
			1 : false,
			2 : false,
			3 : false,
			4 : false,
			5 : false,
			6 : false
		}
		load_game()
		SaveLoad.loading = false
	else:
		# Fresh game: seed default per-player colors/names/ready-state.
		colors = {
			1 : "blue",
			2 : "green",
			3 : "yellow",
			4 : "red",
			5 : "black",
			6 : "white"
		}
		names = {
			1 : TranslationServer.translate("PLAYER_1"),
			2 : TranslationServer.translate("PLAYER_2"),
			3 : TranslationServer.translate("PLAYER_3"),
			4 : TranslationServer.translate("PLAYER_4"),
			5 : TranslationServer.translate("PLAYER_5"),
			6 : TranslationServer.translate("PLAYER_6")
		}
		readied = {
			1 : false,
			2 : false,
			3 : false, 
			4 : false,
			5 : false,
			6 : false
		}

func _input(event):
	if in_game:
		# Each player has their own rebindable "PlayerN" input action; choose_destination
		# takes a 0-based index while the action names are 1-based.
		if event.is_pressed() and event.is_action("Player1") and not_waiting:
			choose_destination(0)
		if event.is_pressed() and event.is_action("Player2") and not_waiting:
			choose_destination(1)
		if event.is_pressed() and event.is_action("Player3") and not_waiting:
			choose_destination(2)
		if event.is_pressed() and event.is_action("Player4") and not_waiting:
			choose_destination(3)
		if event.is_pressed() and event.is_action("Player5") and not_waiting:
			choose_destination(4)
		if event.is_pressed() and event.is_action("Player6") and not_waiting:
			choose_destination(5)
	if event.is_action_pressed("Options"):
		if paused:
			_on_close_options_menu()
		else:
			paused = true
			%GameUnfocusMask.show()
			%GameButtonMasker.show()

func _on_color_selection(player: int, color: String):
	change_color(player, color)

func _on_ready_pressed(player: int):
	toggle_ready(player)

func _on_home_swap_button_pressed(player: int) -> void:
	swap_home_city(player)
