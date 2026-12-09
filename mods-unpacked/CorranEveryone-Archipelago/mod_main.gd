extends Node


const CORRANEVERYONE_ARCHIPELAGO_DIR := "CorranEveryone-Archipelago"
const CORRANEVERYONE_ARCHIPELAGO_LOG_NAME := "CorranEveryone-Archipelago:Main"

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
	ModLoaderMod.install_script_extension('res://mods-unpacked/CorranEveryone-Archipelago/extensions/Scripts/Initializer.gd')


func add_translations() -> void:
	translations_dir_path = mod_dir_path.path_join("translations")
	# ModLoaderMod.add_translation(translations_dir_path.path_join(""))


func _ready() -> void:
	ModLoaderLog.info("Ready!", CORRANEVERYONE_ARCHIPELAGO_LOG_NAME)
