extends Control

var taskpanel_Scene = preload("res://scenes/taskpanel.tscn") # task card
@onready var task_list_container: VBoxContainer = $Panel/VBoxContainer/MarginContainer4/Panel/ScrollContainer/VBoxContainer
@onready var task_input : LineEdit = $Panel/VBoxContainer/MarginContainer5/Panel/HBoxContainer/MarginContainer/LineEdit
@onready var date_label: Label = $Panel/VBoxContainer/MarginContainer3/Label
@onready var placeholder_label = $Panel/VBoxContainer/MarginContainer4/Panel/Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	show_todays_date()
	_update_placeholder()
	task_list_container.child_entered_tree.connect(_on_tasks_changed)
	task_list_container.child_exiting_tree.connect(_on_tasks_changed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	var task_text := task_input.text.strip_edges()
	if task_text.is_empty():
		return
		
	var new_card := taskpanel_Scene.instantiate()
	task_list_container.add_child(new_card)
	new_card.set_task_title(task_text)
	task_input.clear()

func _on_task_submitted(_new_text: String) -> void:
	_on_button_pressed()
	
func show_todays_date() -> void:
	# Option A: Simple YYYY-MM-DD format (e.g., "2026-12-26")
	# date_label.text = Time.get_date_string_from_system()

	# Option B: Readable format (e.g., "Saturday, Dec 26, 2026")
	var date = Time.get_date_dict_from_system()
	var weekdays = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
	var months = ["", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
	
	var day_name = weekdays[date["weekday"]]
	var month_name = months[date["month"]]
	
	date_label.text = "%s, %s %d, %d" % [day_name, month_name, date["day"], date["year"]]
	
func _update_placeholder() -> void:
	placeholder_label.visible = task_list_container.get_child_count() == 0
	
func _on_tasks_changed(_node: Node) -> void:
	# Wait 1 frame so queue_free() finishes removing a deleted task before counting
	await get_tree().process_frame
	_update_placeholder()
