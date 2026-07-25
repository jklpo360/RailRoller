extends Node2D

signal response

var confirming = false

func check_for_save() -> void:
	# Refreshes the displayed save info; only reveals the Load button if a save file exists.
	await SaveLoad.check_for_save()
	if SaveLoad.saved:
		%SaveName.text = SaveLoad.save_name
		%LoadButton.show()

func _on_refresh_button_pressed() -> void:
	check_for_save()

func _on_close_button_pressed() -> void:
	response.emit("close")

func _on_load_button_pressed() -> void:
	# When load_game is emitted, main.gd opens the saved scene and skips the pre-game setup menu.
	GlobalSignals.load_game.emit()
	%SaveButton.show()
	%ExitButton.show()
