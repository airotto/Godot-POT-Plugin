@tool
extends EditorPlugin


var pot_plugin_dock:EditorDock

func _enter_tree() -> void:
	var localization:Control = EditorInterface.get_base_control().find_child("*Localization*", true, false)
	var tab_container:TabContainer = localization.get_child(0)
	
	const POT_PLUGIN = preload("res://addons/pot_plugin/scene/pot_plugin.tscn")
	pot_plugin_dock= POT_PLUGIN.instantiate()
	
	add_dock(pot_plugin_dock)


func _exit_tree() -> void:
	if pot_plugin_dock:
		remove_dock(pot_plugin_dock)
		pot_plugin_dock.queue_free()
