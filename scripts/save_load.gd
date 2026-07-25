extends Node

var save_location = "user://SaveFile.json"
var saved = false
var loading = false
var save_name = ""

var save_contents: Dictionary = {}

func _ready():
	print(save_location)
	if not OS.is_debug_build():
		# Exported builds save next to the executable instead of user:// so the save is
		# visible/portable alongside the game folder.
		save_location = OS.get_executable_path().get_base_dir().path_join("SaveFile.json")
	print(save_location)
	check_for_save()

func check_for_save():
	# Checks if a save file currently exists.
	if FileAccess.file_exists(save_location):
		await load_save()
	return

func load_save():
	if FileAccess.file_exists(save_location):
		var file = FileAccess.open(save_location, FileAccess.READ)
		var data = file.get_var()
		file.close()

		save_contents = data.duplicate()
		saved = true
		# Save "name" shown to the user is just the file's last-modified date (YYYY-MM-DD).
		save_name = Time.get_datetime_string_from_unix_time(FileAccess.get_modified_time(save_location)).substr(0, 10)
	return

func save_game(names, colors, primary_events,
	secondary_events, home_cities, home_city_regions,
	old_destinations, old_destination_regions, destinations,
	destination_regions, rewards) -> void:
		# Called by Game with its full in-memory state; keys here must match what load_game()
		# in main.gd/Game expects when reconstructing a session from save_contents.
		save_contents = {}
		save_contents.set("names", names)
		save_contents.set("colors", colors)
		save_contents.set("primary_events", primary_events)
		save_contents.set("secondary_events", secondary_events)
		save_contents.set("home_cities", home_cities)
		save_contents.set("home_city_regions", home_city_regions)
		save_contents.set("old_destinations", old_destinations)
		save_contents.set("old_destination_regions", old_destination_regions)
		save_contents.set("destinations", destinations)
		save_contents.set("destination_regions", destination_regions)
		save_contents.set("rewards", rewards)
		
		var file = FileAccess.open(save_location, FileAccess.WRITE)
		file.store_var(save_contents.duplicate())
		saved = true
		file.close()
		save_name = Time.get_datetime_string_from_unix_time(FileAccess.get_modified_time(save_location)).substr(0, 10)
		print("file saved! save name will be: %s" % save_name)
