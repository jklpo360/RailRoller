extends Node2D

signal response

var selecting_language = false
var language_buttons
var check_icon = load("res://texture/icons/menu_icons/check_icon.png")
var currently_checked
# Maps locale code to the index of its LanguageCheckButton in language_buttons, so the check
# icon can be moved between buttons by index instead of searching by locale each time.
var language_order_dictionary = {
	"en": 0,
	"ja": 1,
	"pt": 2,
	"es": 3
}

func _ready():
	GlobalSignals.start_pre_game.connect(_on_start_pre_game, ConnectFlags.CONNECT_PERSIST)
	GlobalSignals.start_game.connect(_on_start_game, ConnectFlags.CONNECT_PERSIST)
	GlobalSignals.exit_game.connect(_on_exit_game, ConnectFlags.CONNECT_PERSIST)
	
	language_buttons = find_children("LanguageCheckButton")
	# TranslationServer.get_locale() returns the OS locale (e.g. "ja_JP", "pt_BR", "en_US"),
	# so pull out the ISO language prefix before looking up the button index.
	var iso_language = TranslationServer.get_locale().split("_")[0]
	if language_order_dictionary.has(iso_language):
		currently_checked = language_order_dictionary.get(iso_language)
	else:
		# Locale not in our supported list (e.g. unrecognized system locale): default to English.
		currently_checked = 0
	language_buttons[currently_checked].icon = check_icon

func _on_close_button_pressed() -> void:
	if not selecting_language:
		response.emit("close")
		GlobalSignals.close_options_menu.emit()

func _on_language_button_pressed() -> void:
	if not selecting_language:
		selecting_language = true
		%OptionUnfocusMask.show()
		%OptionButtonMasker.show()
		%LanguageMenu.show()

func _on_language_close_button_pressed() -> void:
	selecting_language = false
	%OptionUnfocusMask.hide()
	%OptionButtonMasker.hide()
	%LanguageMenu.hide()
	
func _on_swap_rule_button_pressed() -> void:
	# frame 0/1 select the button's unchecked/checked sprite in its AnimatedTexture/SpriteFrames.
	if Settings.swap_rule:
		Settings.swap_rule = false
		GlobalSignals.swap_rule_toggled.emit()
		%SwapRule.frame = 0
	else:
		Settings.swap_rule = true
		GlobalSignals.swap_rule_toggled.emit()
		%SwapRule.frame = 1

func _on_show_regions_button_pressed() -> void:
	if Settings.show_regions:
		Settings.show_regions = false
		GlobalSignals.show_regions_toggled.emit()
		%ShowRegions.frame = 0
	else:
		Settings.show_regions = true
		GlobalSignals.show_regions_toggled.emit()
		%ShowRegions.frame = 1

func _on_language_check_button_pressed(language_string) -> void:
	GlobalSignals.change_language.emit(language_string)
	var pressed_button = language_order_dictionary.get(language_string)
	if not pressed_button == currently_checked:
		# Moves the check icon off the previously selected language onto the new one.
		language_buttons[currently_checked].icon = null
		language_buttons[pressed_button].icon = check_icon
		currently_checked = pressed_button

func _on_start_pre_game() -> void:
	# Player setup (colors/ready-up) is underway: reveal the Exit row, but Save stays hidden
	# until _on_start_game confirms the game has actually begun.
	%BottomRow.show()

func _on_save_button_pressed() -> void:
	GlobalSignals.save_game.emit()

func _on_start_game() -> void:
	%SaveButton.show()

func _on_exit_button_pressed() -> void:
	GlobalSignals.exit_game.emit()

func _on_exit_game() -> void:
	%SaveButton.hide()
	%BottomRow.hide()
	self.hide()
