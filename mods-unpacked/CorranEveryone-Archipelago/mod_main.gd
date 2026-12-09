extends Node


const CORRANEVERYONE_ARCHIPELAGO_DIR := "GodotModding-ExampleMod"
const CORRANEVERYONE_ARCHIPELAGO_LOG_NAME := "GodotModding-ExampleMod:Main"

var mod_dir_path := ""
var extensions_dir_path := ""
var translations_dir_path := ""

func _init() -> void:
	mod_dir_path = ModLoaderMod.get_unpacked_dir().path_join(CORRANEVERYONE_ARCHIPELAGO_DIR)
	# Add extensions
	install_script_extensions()
	# Add translations
	add_translations()
	print("CorranEveryone-Archipelago loaded!")


func install_script_extensions() -> void:
	extensions_dir_path = mod_dir_path.path_join("extensions")
	# ModLoaderMod.install_script_extension(extensions_dir_path.path_join(...))


func add_translations() -> void:
	translations_dir_path = mod_dir_path.path_join("translations")
	# ModLoaderMod.add_translation(translations_dir_path.path_join(...))


func _ready() -> void:
	ModLoaderLog.info("Ready!", CORRANEVERYONE_ARCHIPELAGO_LOG_NAME)
