extends RayCast3D
class_name InteractionController

var harvestable_node: bool = false

func _physics_process(_delta: float) -> void:
	if is_colliding():
		var hit = get_collider()
		harvestable_node = hit and hit is HarvestableNode
			
