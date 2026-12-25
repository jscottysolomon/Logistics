class_name Factory extends Node2D

class ProductionLine:
	var widget_id = 0
	var efficiency = 1.0
	var timer: Timer
	var producing: bool = true
	
	func _init(w_widget_id, w_efficiency, owner: Node, w_producing):
		widget_id = w_widget_id
		efficiency = w_efficiency
		producing = w_producing
		
		var widget = RecipeDatabase.book.get_widget(widget_id)
		
		timer = Timer.new()
		timer.wait_time = widget.time / efficiency
		timer.one_shot = false
		owner.add_child(timer)
		timer.timeout.connect(owner._on_production_line_timeout.bind(widget_id))
		timer.start()

@export var production_line_num: int = 2
var lines : Array[ProductionLine] = []
@onready var inventory: Inventory = get_node("Inventory")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lines.resize(production_line_num)
	
	lines.append(ProductionLine.new(7,1,self,true))
		
	#line.production_num = 1
	##var ii = 0
	#for i in range(production_line_num):
	#	var line := ProductionLine.new()
	#	var timer := Timer.new()
#
	#	timer.wait_time = 2.0
	#	timer.one_shot = false
	#	timer.timeout.connect(_on_timer_timeout.bind(line))
#
	#	line.timer = timer
	#	add_child(timer)
	#	lines.append(line)
#
	#	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_production_line_timeout(id: int):
		var widget = RecipeDatabase.book.get_widget(id)
		inventory.add_amount(id,widget.output)
		
		print("Amt: ", inventory.get_amount(id))
	
