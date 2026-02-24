extends StaticBody3D
class_name HarvestableNode

@export var node_name: String
@export var node_max_health: int = 3
@export var node_damage_required: int = 1

@export_category("Drops")
@export var dropped_item_scene: PackedScene
@export_group("Drop Quantity")
@export var min_drop_amount: int = 1
@export var max_drop_amount: int = 3

var current_health: int

func _ready() -> void:
	current_health = node_max_health

# Damage will be calculated by tool
# Return bool to let controller know if hit was success or not
func harvest(damage: int = 1) -> bool:
	
	# Tool does not do enough damage to harvest this node
	if damage < node_damage_required:
		print("Damage not strong enough")
		return false
		
	current_health -= damage
	if current_health <= 0:
		var drop_amount = randi_range(min_drop_amount, max_drop_amount)
		var position = global_position
		
		for i in range(drop_amount):
			var drop = dropped_item_scene.instantiate()
			drop.global_position = position
			get_parent().add_child(drop)
			
		queue_free()
	
	return true
