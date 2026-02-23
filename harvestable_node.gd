extends StaticBody3D
class_name HarvestableNode

@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D

@export var node_name: String

@export var enable_color_overlay: bool = false
@export_color_no_alpha var overlay_color: Color

func _ready() -> void:
	if(enable_color_overlay):
		var material = mesh_instance_3d.get_surface_override_material(0)
		if material is StandardMaterial3D:
			material.albedo_color = overlay_color

func harvest() -> void:
	print("Harvested: " + node_name)
	queue_free()
