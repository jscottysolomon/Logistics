class_name RecipieBook extends Resource

class Widget:
	var id: int = -1
	var widget_name: String = "NAME"
	var input: Dictionary[int,int] = {}
	var output: int = 1
	var time: float = 1.0
	var pallete = 10
	
	func _init(w_id: int, w_widget_name: String, w_input: Dictionary[int, int], w_output: int, w_time: float, w_pallet):
		id = w_id
		widget_name = w_widget_name
		input = w_input
		output = w_output
		time = w_time
		pallete = w_pallet
	
var widgets: Dictionary[int, Widget] = {}


# Called when the node enters the scene tree for the first time.
func _init() -> void:
	add_widget(0, "Wood Pulp",{},40,50,50)
	add_widget(1, "Oil",{},40,50,50)
	add_widget(2, "Resin",{},40,50,50)
	add_widget(3, "Wafer",{},40,50,50)
	add_widget(4, "Specialty Chemical",{},40,50,50)
	add_widget(5, "Copper",{},40,50,50)
	add_widget(6, "Steel Sheet",{},40,50,50)
	
	add_widget(7, "Rubber",{1: 3, 2: 2},50,5,200)
	add_widget(8, "Plastic Pellete",{1: 3, 2: 1},100,20,500)
	add_widget(9, "Copper Wire",{5: 2},100,20,500)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func add_widget(id: int, widget_name: String, input: Dictionary[int, int], output: int, time: float, pallete: int) -> void:
	var widget = Widget.new(id,widget_name,input,output,time,pallete)
	widgets[id] = widget
	
func get_widget(id: int) -> Widget:
	return widgets.get(id) as Widget
