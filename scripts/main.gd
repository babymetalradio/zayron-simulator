extends Node3D

# PROBE v4: script minimo para aislar si main.gd carga en Android.
# Sin preloads, sin builders del juego original. El original esta en
# git (01541cc) y en ~/workspace/zayron-backups/main.gd.v3-01541cc.

var _probe_label: Label
var _probe_timer: Timer

func _ready() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 100
	add_child(layer)
	var bg := ColorRect.new()
	bg.color = Color(0, 0, 0, 0.55)
	bg.set_anchors_preset(Control.PRESET_CENTER_TOP)
	bg.position = Vector2(-310, 8)
	bg.size = Vector2(620, 110)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(bg)
	_probe_label = Label.new()
	_probe_label.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_probe_label.position = Vector2(-302, 14)
	_probe_label.size = Vector2(604, 100)
	_probe_label.add_theme_font_size_override("font_size", 26)
	_probe_label.add_theme_color_override("font_color", Color(1, 1, 1))
	_probe_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_probe_label.text = "PROBE v4: SCRIPT SI CORRE"
	layer.add_child(_probe_label)
	var vbg := ColorRect.new()
	vbg.color = Color(0, 0, 0, 0.55)
	vbg.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	vbg.position = Vector2(0, -44)
	vbg.size = Vector2(320, 44)
	vbg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(vbg)
	var version_label := Label.new()
	version_label.text = "Zayron DEBUG v4"
	version_label.add_theme_font_size_override("font_size", 24)
	version_label.add_theme_color_override("font_color", Color(1, 1, 1))
	version_label.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	version_label.position = Vector2(10, -38)
	version_label.size = Vector2(300, 32)
	version_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(version_label)
	var ground := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(60, 60)
	ground.mesh = plane
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.2, 0.5, 0.25)
	ground.material_override = mat
	add_child(ground)
	var cam := Camera3D.new()
	cam.position = Vector3(0, 9, 22)
	cam.rotation_degrees = Vector3(-22, 0, 0)
	cam.current = true
	cam.fov = 70.0
	add_child(cam)
	_probe_timer = Timer.new()
	_probe_timer.wait_time = 0.5
	_probe_timer.autostart = true
	_probe_timer.timeout.connect(_on_probe_timer)
	add_child(_probe_timer)

func _on_probe_timer() -> void:
	var cam := get_viewport().get_camera_3d()
	var cam_text := "SI" if is_instance_valid(cam) else "NO"
	_probe_label.text = "PROBE v4: SCRIPT SI CORRE\nCAMARA: %s | FPS: %d" % [cam_text, Engine.get_frames_per_second()]
