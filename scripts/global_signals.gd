extends Node

# Autoload singleton acting as a global event bus: unrelated scenes/scripts connect to and
# emit these signals to communicate without direct references to each other. Each signal is
# only emitted/connected from other scripts, so the editor sees no local emit and warns
# "unused_signal" without the ignore annotations below.
@warning_ignore("unused_signal")
signal change_keybind(player, primary, text, contents)
@warning_ignore("unused_signal")
signal evict_duplicate_keybind_action_index(player, action_index)
@warning_ignore("unused_signal")
signal bump_keybind_action_index(player)

# RegionMenu: request_region opens the region-picker for a player; return_region reports back
# the region code the player chose.
@warning_ignore("unused_signal")
signal request_region(player)
@warning_ignore("unused_signal")
signal return_region(region, player)

@warning_ignore("unused_signal")
signal open_num_players_menu
@warning_ignore("unused_signal")
signal close_num_players_menu
@warning_ignore("unused_signal")
signal close_options_menu

@warning_ignore("unused_signal")
signal open_options_menu
@warning_ignore("unused_signal")
signal change_language(locale_code)
@warning_ignore("unused_signal")
signal swap_rule_toggled
@warning_ignore("unused_signal")
signal show_regions_toggled

@warning_ignore("unused_signal")
signal start_pre_game
@warning_ignore("unused_signal")
signal start_game
@warning_ignore("unused_signal")
signal load_game # main.gd instantiates the saved player-count scene and restores state
@warning_ignore("unused_signal")
signal save_game
@warning_ignore("unused_signal")
signal exit_game
