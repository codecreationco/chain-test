extends Control
## مشهد تجربة السلسلة. ما له علاقة باللعبة نفسها.
## يثبت ثلاث أشياء على الجهاز: إن التطبيق يشتغل ويرسم، إن اللمس يوصل،
## وإن اهتزاز التلفون يشتغل. ويعرض معلومات تساعد في التشخيص.

var _taps := 0
var _spinner: ColorRect
var _info: Label
var _tap_label: Label


func _ready() -> void:
	var bg := ColorRect.new()
	bg.color = Color("1f2a36")
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(center)

	var box := VBoxContainer.new()
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 10)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	center.add_child(box)

	box.add_child(_make_label("CHAIN TEST OK", 36, Color("7ee081")))
	# سطر عربي: يختبر إذا الخط العربي يطلع على الجهاز بدون ما نحط خط داخل المشروع.
	box.add_child(_make_label("اشتغل التطبيق على الجهاز", 22, Color.WHITE))

	# المربع الدوّار داخل حامل عادي، لأن الحاويات ترجّع دوران أطفالها للصفر.
	var holder := Control.new()
	holder.custom_minimum_size = Vector2(80, 80)
	holder.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(holder)

	_spinner = ColorRect.new()
	_spinner.color = Color("f2b134")
	_spinner.size = Vector2(48, 48)
	_spinner.position = Vector2(16, 16)
	_spinner.pivot_offset = Vector2(24, 24)
	_spinner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	holder.add_child(_spinner)

	_tap_label = _make_label("", 20, Color("f2b134"))
	box.add_child(_tap_label)

	_info = _make_label("", 13, Color("9fb3c8"))
	box.add_child(_info)

	_refresh_tap_label()


func _process(delta: float) -> void:
	_spinner.rotation += delta * 2.0
	var v := Engine.get_version_info()
	_info.text = "Godot %s | %s | %s | %dx%d | %d fps" % [
		v.string,
		OS.get_name(),
		RenderingServer.get_current_rendering_method(),
		DisplayServer.window_get_size().x,
		DisplayServer.window_get_size().y,
		Engine.get_frames_per_second(),
	]


func _input(event: InputEvent) -> void:
	# اللمس يوصل كضغطة ماوس تلقائياً (الإعداد الافتراضي)، فنعد من مكان واحد.
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_taps += 1
		_refresh_tap_label()
		_spinner.color = Color.from_hsv(randf(), 0.7, 0.95)
		Input.vibrate_handheld(40)


func _refresh_tap_label() -> void:
	_tap_label.text = "Taps: %d  (tap anywhere)" % _taps


func _make_label(text: String, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	return label
