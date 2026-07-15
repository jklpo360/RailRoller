extends Button
class_name KeybindButton

@export var action : String
@export var action_event_index : int = 0
@export var player: int
var primary : bool
var evicter: bool = false

var key_icons: Dictionary = {
	"Waiting" : load("res://texture/icons/menu_icons/waiting_icon.png"),
	"Escape": load("res://texture/icons/key_icons/escape_icon.png"),
	"F1": load("res://texture/icons/key_icons/f1_icon.png"),
	"F2": load("res://texture/icons/key_icons/f2_icon.png"),
	"F3": load("res://texture/icons/key_icons/f3_icon.png"),
	"F4": load("res://texture/icons/key_icons/f4_icon.png"),
	"F5": load("res://texture/icons/key_icons/f5_icon.png"),
	"F6": load("res://texture/icons/key_icons/f6_icon.png"),
	"F7": load("res://texture/icons/key_icons/f7_icon.png"),
	"F8": load("res://texture/icons/key_icons/f8_icon.png"),
	"F9": load("res://texture/icons/key_icons/f9_icon.png"),
	"F10": load("res://texture/icons/key_icons/f10_icon.png"),
	"F11": load("res://texture/icons/key_icons/f11_icon.png"),
	"F12": load("res://texture/icons/key_icons/f12_icon.png"),
	"QuoteLeft": load("res://texture/icons/key_icons/tilda_icon.png"),
	"CapsLock" : load("res://texture/icons/key_icons/caps_lock_icon.png"),
	"Shift" : load("res://texture/icons/key_icons/shift.png"),
	"Ctrl" : load("res://texture/icons/key_icons/control_icon.png"),
	"Windows": load("res://texture/icons/key_icons/windows.png"),
	"Alt": load("res://texture/icons/key_icons/alt.png"),
	"Menu": load("res://texture/icons/key_icons/menu.png"),
	"Space": load("res://texture/icons/key_icons/space.png"),
	"Minus": load("res://texture/icons/key_icons/minus_icon.png"),
	"Equal": load("res://texture/icons/key_icons/equals_icon.png"),
	"Backspace" : load("res://texture/icons/key_icons/backspace_icon.png"),
	"BracketLeft" : load("res://texture/icons/key_icons/left_bracket_icon.png"),
	"BracketRight" : load("res://texture/icons/key_icons/right_bracket_icon.png"),
	"BackSlash" : load("res://texture/icons/key_icons/backslash_icon.png"),
	"Semicolon" : load("res://texture/icons/key_icons/semicolon_icon.png"),
	"Apostrophe" : load("res://texture/icons/key_icons/apostraphe_icon.png"),
	"Enter" : load("res://texture/icons/key_icons/enter_icon.png"),
	"Comma" : load("res://texture/icons/key_icons/comma_icon.png"),
	"Period" : load("res://texture/icons/key_icons/period_icon.png"),
	"Slash" : load("res://texture/icons/key_icons/slash_icon.png"),
	"Insert": load("res://texture/icons/key_icons/insert.png"),
	"Delete": load("res://texture/icons/key_icons/delete_icon.png"),
	"Home": load("res://texture/icons/key_icons/home.png"),
	"End": load("res://texture/icons/key_icons/end.png"),
	"PageUp": load("res://texture/icons/key_icons/page_up.png"),
	"PageDown": load("res://texture/icons/key_icons/page_down.png"),
	"Up": load("res://texture/icons/key_icons/up.png"),
	"Down": load("res://texture/icons/key_icons/down.png"),
	"Left": load("res://texture/icons/key_icons/left.png"),
	"Right": load("res://texture/icons/key_icons/right.png"),
	"Kp 1": load("res://texture/icons/key_icons/numpad_1.png"),
	"Kp 2": load("res://texture/icons/key_icons/numpad_2.png"),
	"Kp 3": load("res://texture/icons/key_icons/numpad_3.png"),
	"Kp 4": load("res://texture/icons/key_icons/numpad_4.png"),
	"Kp 5": load("res://texture/icons/key_icons/numpad_5.png"),
	"Kp 6": load("res://texture/icons/key_icons/numpad_6.png"),
	"Kp 7": load("res://texture/icons/key_icons/numpad_7.png"),
	"Kp 8": load("res://texture/icons/key_icons/numpad_8.png"),
	"Kp 9": load("res://texture/icons/key_icons/numpad_9.png"),
	"Kp 0": load("res://texture/icons/key_icons/numpad_0.png"),
	"Kp Period": load("res://texture/icons/key_icons/numpad_period.png"),
	"Kp Equals": load("res://texture/icons/key_icons/numpad_equals.png"),
	"Kp Enter": load("res://texture/icons/key_icons/numpad_enter.png"),
	"Kp Plus": load("res://texture/icons/key_icons/numpad_plus.png"),
	"Kp Add": load("res://texture/icons/key_icons/numpad_plus.png"),
	"Kp Minus": load("res://texture/icons/key_icons/numpad_minus.png"),
	"Kp Subtract": load("res://texture/icons/key_icons/numpad_minus.png"),
	"Kp Multiply": load("res://texture/icons/key_icons/numpad_asterisk.png"),
	"Kp Divide": load("res://texture/icons/key_icons/numpad_divide.png"),
	"NumLock": load("res://texture/icons/key_icons/num_lock.png"),
	"ScrollLock": load("res://texture/icons/key_icons/scroll_lock.png"),
	"Yen": load("res://texture/icons/key_icons/yen_icon.png"),
	"VolumeMute": load("res://texture/icons/key_icons/mute.png"),
	"VolumeDown": load("res://texture/icons/key_icons/volume_down.png"),
	"VolumeUp": load("res://texture/icons/key_icons/volume_up.png"),
	"Pause": load("res://texture/icons/key_icons/pause.png")
}

func _ready():
	primary = action_event_index == 0
	toggle_mode = true
	_toggled(false)
	GlobalSignals.change_keybind.connect(_on_change_keybind, ConnectFlags.CONNECT_PERSIST)
	GlobalSignals.evict_duplicate_keybind_action_index.connect(_on_evict_duplicate_keybind_action_index, ConnectFlags.CONNECT_PERSIST)
	GlobalSignals.bump_keybind_action_index.connect(_on_bump_action_index, ConnectFlags.CONNECT_PERSIST)

func _toggled(toggled_on: bool):
	if !action or !InputMap.has_action(action):
		return
	
	if toggled_on:
		text = ""
		icon = key_icons.get("Waiting")
		return
	
	if action_event_index >= InputMap.action_get_events(action).size():
		text = ""
		icon = null
		return
	
	var input = InputMap.action_get_events(action)[action_event_index]
	if input is InputEventKey:
		if input.physical_keycode != 0:
			text = OS.get_keycode_string(input.physical_keycode)
			print(text)
			if key_icons.has(text):
				icon = key_icons.get(text)
				text = ""
				GlobalSignals.change_keybind.emit(
					player, 
					primary,
					false,
					icon
				)
			else:
				icon = null
				GlobalSignals.change_keybind.emit(
					player, 
					primary,
					true,
					text
				)
		else:
			text = OS.get_keycode_string(input.keycode)
			print(text)
			if key_icons.has(text):
				icon = key_icons.get(text)
				text = ""
				GlobalSignals.change_keybind.emit(
					player, 
					primary,
					false,
					icon
				)
			else:
				icon = null
				GlobalSignals.change_keybind.emit(
					player, 
					primary,
					true,
					text
				)

func _unhandled_input(event: InputEvent) -> void:
	if !InputMap.has_action(action) or !is_pressed():
		return
	
	if event.is_pressed() and (event is InputEventKey):
		var action_events_list = InputMap.action_get_events(action)
		if action_event_index < action_events_list.size():
			InputMap.action_erase_event(action, action_events_list[action_event_index])
		
		InputMap.action_add_event(action, event)
		action_event_index = InputMap.action_get_events(action).size() - 1
		evicter = true
		GlobalSignals.evict_duplicate_keybind_action_index.emit(player, action_event_index)
		button_pressed = false
		release_focus()

func _input(event: InputEvent):
	if event.is_pressed() and event is InputEventMouseButton:
		button_pressed = false
		release_focus()

func _on_change_keybind(player: int, primary: bool, is_text: bool, contents) -> void:
	if not (player == self.player and primary == self.primary):
		if is_text:
			if text == contents:
				text = ""
				if not player == self.player:
					var action_events_list = InputMap.action_get_events(action)
					if action_event_index < action_events_list.size():
						InputMap.action_erase_event(action, action_events_list[action_event_index])
					if action_event_index == 0 and InputMap.action_get_events(action).size() > 0:
						action_event_index = 2
						GlobalSignals.bump_keybind_action_index.emit(self.player)
		else:
			if icon == contents:
				icon = null
				if not player == self.player:
					var action_events_list = InputMap.action_get_events(action)
					if action_event_index < action_events_list.size():
						InputMap.action_erase_event(action, action_events_list[action_event_index])
					if action_event_index == 0 and InputMap.action_get_events(action).size() > 0:
						action_event_index = 2
						GlobalSignals.bump_keybind_action_index.emit(self.player)

func _on_evict_duplicate_keybind_action_index(player: int, action_index: int):
	if player == self.player and action_index == action_event_index:
		if evicter:
			evicter = false
		else:
			if action_event_index == 0:
				action_event_index = 1
			elif action_event_index == 1:
				action_event_index = 0
			else:
				print("invalid action event index was found while trying to evict!")

func _on_bump_action_index(player):
	if self.player == player:
		action_event_index -= 1
