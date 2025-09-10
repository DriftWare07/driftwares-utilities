@tool
extends EditorPlugin

var icon = preload("dw_utilities.png")

func _enter_tree() -> void:
	# Initialization of the plugin goes here.
	add_custom_type("Instancer3D", "Node3D", preload("nodes/instancer3D.gd"), icon)
	add_custom_type("Health Component", "Node", preload("nodes/healthcomponent.gd"), icon)
	add_custom_type("Hitbox Component", "Area3D", preload("nodes/hitboxcomponent.gd"), icon)
	add_custom_type("Damage Component", "Area3D", preload("nodes/damagecomponent.gd"), icon)


func _exit_tree() -> void:
	# Clean-up of the plugin goes here.
	remove_custom_type("Instancer3D")
	remove_custom_type("Health Component")
	remove_custom_type("Hitbox Component")
	remove_custom_type("Damage Component")
