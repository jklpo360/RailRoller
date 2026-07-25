extends Node2D

var current_player

# Button names
# 0 NorthWest
# 1 Plains
# 2 NorthCentral
# 3 NorthEast
# 4 SouthWest
# 5 SouthCentral
# 6 SouthEast
# 7 Minimize

func _ready():
	GlobalSignals.request_region.connect(_on_choose_region, CONNECT_PERSIST)
	GlobalSignals.exit_game.connect(_on_exit_game, CONNECT_PERSIST)

func _on_choose_region(player):
	# Remembers which player this picker session is for, so the region buttons below know
	# who to attribute the choice to when emitting return_region.
	show()
	current_player = player

func _on_north_west_pressed() -> void:
	if not minimized:
		hide()
		GlobalSignals.return_region.emit("NW", current_player)


func _on_plains_pressed() -> void:
	if not minimized:
		hide()
		GlobalSignals.return_region.emit("P", current_player)


func _on_north_central_pressed() -> void:
	if not minimized:
		hide()
		GlobalSignals.return_region.emit("NC", current_player)


func _on_north_east_pressed() -> void:
	if not minimized:
		hide()
		GlobalSignals.return_region.emit("NE", current_player)


func _on_south_west_pressed() -> void:
	if not minimized:
		hide()
		GlobalSignals.return_region.emit("SW", current_player)


func _on_south_central_pressed() -> void:
	if not minimized:
		hide()
		GlobalSignals.return_region.emit("SC", current_player)


func _on_south_east_pressed() -> void:
	if not minimized:
		hide()
		GlobalSignals.return_region.emit("SE", current_player)

var minimized = false

func _on_minimize_pressed() -> void:
	# Raises the FPS cap while minimized/animating so the shrink lerp in _process plays smoothly.
	Engine.max_fps = 30
	minimized = true

func _input(event):
	# Any input while minimized restores the menu (animates back via _process).
	if event.is_pressed() and minimized:
		minimized = false

var alpha = 0
var starting_scale = Vector2(1, 1)
var ending_scale = Vector2(0.25, 0.25)
var starting_offset = Vector2(0, 0)
var ending_offset = Vector2(800, -400)
var animation_speed = 4

# Drives the minimize/restore animation by lerping scale and position toward the corner using
# `alpha` as the 0-1 progress value; runs every frame only while a transition is in progress.
func _process(delta: float) -> void:
	if minimized:
		if alpha < 1:
			alpha += delta * animation_speed
			if alpha > 1:
				alpha = 1
			scale = lerp(starting_scale, ending_scale, alpha)
			position = lerp(starting_offset, ending_offset, alpha)
	else:
		if alpha > 0:
			alpha -= delta * animation_speed
			if alpha <= 0:
				alpha = 0
				# Animation finished restoring: drop the FPS cap back down since this menu
				# is idle (fully visible, static) most of the time.
				Engine.max_fps = 10
			scale = lerp(starting_scale, ending_scale, alpha)
			position = lerp(starting_offset, ending_offset, alpha)


func _on_exit_game() -> void:
	hide()
