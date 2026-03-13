@tool
extends Node2D

enum ResizeState {BODY, MARGIN}

enum ObjectMode {NORMAL, DRAG}





@export var rect_position: = Vector2(0, 0):
	set (v): 
		rect_position = v; reposition_rect(rect_position)

@export var body_rect_size: = Vector2(32, 32):
	set (v): 
		body_rect_size = v; 
		resize_state = ResizeState.BODY; resize_rect(body_rect_size, resize_state)
@export var margin: = Vector2(10, 10):
	set (v):
		margin = v; resize_state = ResizeState.MARGIN; resize_rect(margin, resize_state); 
var body_rect: Rect2
var margin_rect: Rect2
var line_colour: = Color.AQUAMARINE

var anchor_rect: Rect2
var resize_state: ResizeState
var object_mode: ObjectMode


func _ready() -> void:
	# body rect init stuff
	body_rect.size = body_rect_size
	body_rect.position += margin / 2
	rect_position = body_rect.position
	# margin rect init stuff
	margin_rect.size = body_rect.size + margin
	
	# anchor rect init stuff
	anchor_rect.size = Vector2(2, margin_rect.size.y - 4)
	anchor_rect.position = Vector2(margin_rect.end.x - 1, margin_rect.position.y + 2)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion && object_mode == ObjectMode.DRAG:
		print("mouse is moving boyyyy!!!!", event.position)
		reposition_rect(event.position)
	
	if not body_rect.has_point(event.position):
		return
	if event is InputEventMouseButton && event.button_index == MOUSE_BUTTON_LEFT:
		print("click works", event.position)
		if not event.is_pressed() && object_mode == ObjectMode.DRAG:
			object_mode = ObjectMode.NORMAL
			print("object mode: ", object_mode)
			return
		object_mode = ObjectMode.DRAG
		print("object mode: ", object_mode)
		return
	


func _draw() -> void:
	draw_rect(body_rect, Color.WHITE, true)
	draw_rect(margin_rect, line_colour, false, 2.0)
	draw_rect(anchor_rect, Color.FIREBRICK, true)
	
	
	
func resize_rect(new_size: Vector2, new_state: ResizeState) -> void:
	match new_state:
		ResizeState.MARGIN:
			margin_rect.size = new_size
		ResizeState.BODY:
			body_rect.size = new_size
			margin_rect.size = body_rect.size + margin
	queue_redraw()
	
func reposition_rect(new_position: Vector2) -> void:
	body_rect.position = new_position
	margin_rect.position =  body_rect.position - margin / 2
	anchor_rect.position = Vector2(margin_rect.end.x - 1, margin_rect.position.y + 2)
	queue_redraw()
