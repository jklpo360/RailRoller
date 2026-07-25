extends Button
class_name KeybindButton

# A toggleable button representing one InputEvent slot (primary or secondary) bound to `action`
# for a given `player`. Clicking it arms "waiting for key" mode; the next key press rebinds
# the action to that key and evicts any other button showing the same key.
@export var action : String
@export var action_event_index : int = 0
@export var player: int
var primary : bool # true if this is the action's 0th (primary) bound event, false if secondary
var evicter: bool = false # true for one frame on the button that just triggered an eviction,
	# so it doesn't also evict itself when it receives its own evict_duplicate_keybind_action_index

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
	# Initializes the displayed text/icon from whatever is currently bound to this action slot.
	_toggled(false)
	GlobalSignals.change_keybind.connect(_on_change_keybind, ConnectFlags.CONNECT_PERSIST)
	GlobalSignals.evict_duplicate_keybind_action_index.connect(_on_evict_duplicate_keybind_action_index, ConnectFlags.CONNECT_PERSIST)
	GlobalSignals.bump_keybind_action_index.connect(_on_bump_action_index, ConnectFlags.CONNECT_PERSIST)

# Refreshes this button's label to reflect the action's current binding, and (when settling
# on a real binding) broadcasts it so other buttons can evict themselves if they show the
# same key/icon. Called both when the toggle state changes and after a new key is bound.
func _toggled(toggled_on: bool):
	if !action or !InputMap.has_action(action):
		return

	if toggled_on:
		# Button just got pressed: show the "waiting for input" placeholder until a key arrives.
		text = ""
		icon = key_icons.get("Waiting")
		return

	if action_event_index >= InputMap.action_get_events(action).size():
		# This slot (e.g. the secondary binding) has no event bound yet: show nothing.
		text = ""
		icon = null
		return

	var input = InputMap.action_get_events(action)[action_event_index]
	if input is InputEventKey:
		# Physical keycode is layout-independent (position on keyboard); prefer it when set,
		# otherwise fall back to the layout-dependent keycode.
		if input.physical_keycode != 0:
			text = OS.get_keycode_string(input.physical_keycode)
			print(text)
			if key_icons.has(text):
				# Known key: show its icon instead of raw text, and tell other buttons what
				# icon now represents this binding so they can detect duplicates.
				icon = key_icons.get(text)
				text = ""
				GlobalSignals.change_keybind.emit(
					player,
					primary,
					false,
					icon
				)
			else:
				# No icon asset for this key: fall back to showing its name as text.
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

# Captures the next key press while this button is toggled on (waiting for input) and binds
# it to this action slot, replacing whatever was there before.
func _unhandled_input(event: InputEvent) -> void:
	if !InputMap.has_action(action) or !is_pressed():
		return

	if event.is_pressed() and (event is InputEventKey):
		var action_events_list = InputMap.action_get_events(action)
		if action_event_index < action_events_list.size():
			InputMap.action_erase_event(action, action_events_list[action_event_index])

		# New event is appended, so its index is always the last one, regardless of what
		# action_event_index was before (matters if this slot previously had no binding).
		InputMap.action_add_event(action, event)
		action_event_index = InputMap.action_get_events(action).size() - 1
		evicter = true
		GlobalSignals.evict_duplicate_keybind_action_index.emit(player, action_event_index)
		button_pressed = false
		release_focus()

func _input(event: InputEvent):
	# Clicking elsewhere with the mouse cancels "waiting for input" mode without rebinding.
	if event.is_pressed() and event is InputEventMouseButton:
		button_pressed = false
		release_focus()

# Broadcast whenever some other button's binding just changed and settled on `contents`
# (text or icon). Any button on a *different* action showing the exact same label/icon is a
# now-duplicate key binding and must clear itself and drop its own InputMap event so the same
# physical key isn't bound to two actions at once.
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
						# Slot 0 was cleared but a secondary event still exists at index 1;
						# 2 is a sentinel meaning "point past the end, no event for this slot"
						# until _on_bump_action_index below shifts it down to the real index 1.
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

# Fired by the button that just captured a new key, for every other button sharing its
# action_event_index within the same player (i.e. the button's primary/secondary counterpart
# on the same action). Since there are only ever 2 slots (0 and 1), swaps to the other one.
func _on_evict_duplicate_keybind_action_index(player: int, action_index: int):
	if player == self.player and action_index == action_event_index:
		if evicter:
			# This is the button that triggered the signal itself; ignore its own broadcast.
			evicter = false
		else:
			if action_event_index == 0:
				action_event_index = 1
			elif action_event_index == 1:
				action_event_index = 0
			else:
				print("invalid action event index was found while trying to evict!")

# Shifts the sentinel index (see _on_change_keybind) back down to the real remaining slot
# once the InputMap events array has actually shrunk by one.
func _on_bump_action_index(player):
	if self.player == player:
		action_event_index -= 1
