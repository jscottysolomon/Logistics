class_name Inventory extends Node2D

var inventory: Dictionary[int,int]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func get_amount(id: int) -> int:
	return inventory.get(id) as int
	
func set_amount(id: int, amount: int) -> void:
	inventory.get(id,amount)
	
func add_amount(id: int, amount: int) -> void:
	inventory[id] = inventory.get(id, 0) + amount
	
func remove_amount(id:int, amount: int) -> void:
	inventory[id] = inventory.get(id, 0) - amount
	
	if(inventory[id] < 0):
		inventory[id] = 0
