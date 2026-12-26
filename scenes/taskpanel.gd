extends Control

@onready var panel = $MarginContainer/Panel/HBoxContainer/MarginContainer/Control/Panel
@onready var panel2 = $MarginContainer/Panel/HBoxContainer/MarginContainer/Control/Panel2
@onready var checkmark = $MarginContainer/Panel/HBoxContainer/MarginContainer/Control/Button/TextureRect
@onready var title_label: RichTextLabel = $MarginContainer/Panel/HBoxContainer/MarginContainer3/RichTextLabel


var raw_text: String = ""

func _ready() -> void:
	title_label.bbcode_enabled = true
	# If text was already set before _ready ran, capture it
	if raw_text == "":
		raw_text = title_label.text

func set_task_title(task_text: String) -> void:
	raw_text = task_text
	# Wait until ready if called immediately after instantiate()
	if not is_node_ready():
		await ready
	_update_display()

func _on_button_pressed() -> void:
	checkmark.visible = !checkmark.visible
	_update_display()

func _update_display() -> void:
	if checkmark.visible:
		title_label.text = "[s][color=#6E7781]" + raw_text + "[/color][/s]"
	else:
		title_label.text = raw_text

func _on_del_button_pressed() -> void:
	queue_free()
