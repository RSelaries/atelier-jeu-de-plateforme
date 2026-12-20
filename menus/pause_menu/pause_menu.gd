extends Node


@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var options_menu: TabContainer = %OptionsMenu
@onready var options_btn: Button = %OptionsBtn


func _ready() -> void:
	close_menu()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"pause_menu"):
		get_viewport().set_input_as_handled()
		open_menu()


func open_menu() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	options_btn.disabled = false
	canvas_layer.show()
	options_menu.hide()
	get_tree().paused = true


func close_menu() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	canvas_layer.hide()
	get_tree().paused = false


func toggle_options_menu(to: bool = true) -> void:
	if to:
		options_btn.disabled = true
		options_menu.current_tab = 1
		options_menu.show()
	else:
		options_btn.disabled = false
		options_menu.hide()


func _on_resume_btn_pressed() -> void:
	close_menu()


func _on_options_btn_pressed() -> void:
	toggle_options_menu(true)


func _on_quit_btn_pressed() -> void:
	get_tree().quit()


func _on_options_menu_tab_clicked(tab: int) -> void:
	if tab == 0: toggle_options_menu(false)
