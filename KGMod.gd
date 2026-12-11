extends Node

const TITLE = "Buckshot Roulette | KGuest"
const ACH = ["ach1", "ach2", "ach3", "ach4", "ach5", "ach6", "ach7", "ach8", "ach9", "ach10", "ach11", "ach12", "ach13", "ach14", "ach15", "ach16"]

var rm
var ss
var hc
var da
var gs
var ih
var im
var scene_id = 0
var next_find = 0.0

var ui_layer
var panel
var hud
var shell_label
var co_label
var money_label
var status_label

var sp_pl_freeze = false
var sp_pl_value = 4
var sp_dl_freeze = false
var sp_dl_value = 4
var sp_show_shells = false
var sp_double = false
var co_freeze = false
var co_value = 4
var co_show_shells = false
var co_double = false
var sharp = false
var render_mode = 0
var theme_idx = 0
var sb = {}
var acc_nodes = []
const THEMES = [["Ocean", 0.60, 0.62], ["Crimson", 0.99, 0.70], ["Forest", 0.36, 0.60], ["Violet", 0.76, 0.58], ["Sunset", 0.07, 0.75], ["Sakura", 0.92, 0.45], ["Cyber", 0.50, 0.70], ["Gold", 0.12, 0.80], ["Mint", 0.44, 0.50], ["Midnight", 0.62, 0.12], ["Halloween", 0.08, 0.90], ["Ice", 0.54, 0.35], ["Lava", 0.02, 0.88], ["Lime", 0.25, 0.78], ["Royal", 0.68, 0.72]]
var base_mode = -1
var win = null
var ctl = {}
var sp_full = false
var co_full = false
var dealer_forget = false
var skip_intro = false
var sp_onehit = false
var co_onehit = false
var fov_on = false
var fov_value = 75.0
var fov_cam = null
var fov_prev = 75.0
var shot_mode = false
var shot_toggle
var pl_label
var pend = ["", ""]
var lock_shell = [0, 0]
var seq_size = -1
var pend_co = ["", ""]
var lock_co = [0, 0]
var seq_size_co = -1
var shell_enforce = false
var speed_on = false
var speed_value = 1.0
var speed_prev = 1.0
var speed_taken = false
var sp_item_idx = 0
var co_item_idx = 0
var co_item_opt
var role_label
var shl
var sel_uid = 0
var player_drops = []
var player_sig = ""
var co_status
var tp_status
var fun_item_opt
var fun_busy = false
var hog = false
var hog_t = 0.0
var hog_btn = null
var info_status = null
var auto_kick = false
var ak_t = 0.0
var ak_btn = null
var dead_since = {}
var room_status
var info_label
var info_last = ""
var room_round = 0
var room_ctl = {}
var room_busy = false
var room_host_state = null
var room_sig = ""
var sh_last_len = -1
var sh_sig = ""
var sh_left = [0, 0]
const PANEL_W = 560.0
const KG_VER = "2.5"
var kg_ver = {}
const KG_CH = 9
var kg_ping = {}
var kg_seen = {}
var kg_ping_t = 0.0
const SP_ITEMS = ["adrenaline", "beer", "burner phone", "cigarettes", "expired medicine", "handcuffs", "handsaw", "inverter", "magnifying glass"]
var money_lock = false
var money_value = 70000.0

class Drop extends VBoxContainer:
	signal item_selected(index)
	var host
	var head
	var list
	var texts = []
	var metas = []
	var selected = -1
	var item_count = 0

	func setup(h):
		host = h
		size_flags_horizontal = Control.SIZE_EXPAND_FILL
		head = Button.new()
		head.focus_mode = Control.FOCUS_NONE
		head.alignment = HORIZONTAL_ALIGNMENT_LEFT
		head.clip_text = true
		head.add_theme_stylebox_override("normal", host.sb["btn"])
		head.add_theme_stylebox_override("hover", host.sb["btn_h"])
		head.add_theme_stylebox_override("pressed", host.sb["btn_p"])
		head.pressed.connect(func(): list.visible = not list.visible)
		add_child(head)
		list = VBoxContainer.new()
		list.visible = false
		list.add_theme_constant_override("separation", 2)
		add_child(list)
		Rebuild()

	func clear():
		texts.clear()
		metas.clear()
		selected = -1
		item_count = 0
		Rebuild()

	func add_item(t):
		texts.append(str(t))
		metas.append(null)
		item_count = texts.size()
		Rebuild()

	func set_item_metadata(i, v):
		if i >= 0 and i < metas.size():
			metas[i] = v

	func get_item_metadata(i):
		if i >= 0 and i < metas.size():
			return metas[i]
		return null

	func select(i):
		selected = i
		Rebuild()

	func Rebuild():
		for c in list.get_children():
			list.remove_child(c)
			c.queue_free()
		var cur = "-"
		if selected >= 0 and selected < texts.size():
			cur = texts[selected]
		head.text = cur + "   v"
		for i in range(texts.size()):
			var b = Button.new()
			b.text = texts[i]
			b.focus_mode = Control.FOCUS_NONE
			b.alignment = HORIZONTAL_ALIGNMENT_LEFT
			b.clip_text = true
			b.add_theme_stylebox_override("normal", host.sb["drop"])
			b.add_theme_stylebox_override("hover", host.sb["drop_h"])
			b.add_theme_stylebox_override("pressed", host.sb["drop_h"])
			if i == selected:
				b.add_theme_color_override("font_color", host.Accent())
			var idx = i
			b.pressed.connect(func():
				selected = idx
				list.visible = false
				Rebuild()
				item_selected.emit(idx))
			list.add_child(b)

const CFG = "user://kgmod.cfg"
const KEYS = [["Insert / F8", [KEY_INSERT, KEY_F8]], ["F9", [KEY_F9]], ["F10", [KEY_F10]], ["Home", [KEY_HOME]], ["Delete", [KEY_DELETE]]]
var ui_scale = 100.0
var opacity = 100.0
var unlock_mouse = true
var key_idx = 0
var hud_size = 22.0
var hud_bottom = false
var prev_mouse = 0
var mouse_taken = false
var dragging = false
var drag_off = Vector2.ZERO
var panel_pos = Vector2(20, 20)

var dh_prev = false
var shell_tick = 0.0
var ach_status = ""

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	LoadCfg()
	MakeShared()
	base_mode = get_tree().root.content_scale_mode
	BuildUi()
	ApplyLayout()
	ApplyRender()

func LoadCfg():
	var c = ConfigFile.new()
	if c.load(CFG) != OK:
		return
	ui_scale = float(c.get_value("menu", "ui_scale", ui_scale))
	opacity = float(c.get_value("menu", "opacity", opacity))
	unlock_mouse = bool(c.get_value("menu", "unlock_mouse", unlock_mouse))
	key_idx = clampi(int(c.get_value("menu", "key_idx", key_idx)), 0, KEYS.size() - 1)
	hud_size = float(c.get_value("menu", "hud_size", hud_size))
	hud_bottom = bool(c.get_value("menu", "hud_bottom", hud_bottom))
	panel_pos = c.get_value("menu", "panel_pos", panel_pos)
	render_mode = clampi(int(c.get_value("menu", "render_mode", render_mode)), 0, 2)
	theme_idx = clampi(int(c.get_value("menu", "theme_idx", theme_idx)), 0, THEMES.size() - 1)

func SaveCfg():
	var c = ConfigFile.new()
	c.load(CFG)
	c.set_value("menu", "ui_scale", ui_scale)
	c.set_value("menu", "opacity", opacity)
	c.set_value("menu", "unlock_mouse", unlock_mouse)
	c.set_value("menu", "key_idx", key_idx)
	c.set_value("menu", "hud_size", hud_size)
	c.set_value("menu", "hud_bottom", hud_bottom)
	c.set_value("menu", "panel_pos", panel.position if panel != null and not sharp else panel_pos)
	c.set_value("menu", "render_mode", render_mode)
	c.set_value("menu", "theme_idx", theme_idx)
	c.save(CFG)

func SaveFeatures():
	var c = ConfigFile.new()
	c.load(CFG)
	for k in ctl:
		var n = ctl[k]
		if n is CheckButton:
			c.set_value("features", k, n.button_pressed)
		else:
			c.set_value("features", k, n.value)
	c.save(CFG)

func LoadFeatures():
	var c = ConfigFile.new()
	if c.load(CFG) != OK:
		return
	for k in ctl:
		if not c.has_section_key("features", k):
			continue
		var n = ctl[k]
		var v = c.get_value("features", k)
		if n is CheckButton:
			n.button_pressed = bool(v)
		else:
			n.value = float(v)

func ViewSize():
	return get_viewport().get_visible_rect().size

func ApplyRender():
	var root = get_tree().root
	var hd = render_mode == 1 or (render_mode == 0 and IsOpen())
	var want = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS if hd else base_mode
	if root.content_scale_mode != want:
		root.content_scale_mode = want

func IsOpen():
	if sharp:
		return win != null and win.visible
	return panel.visible

func CalcScale():
	if sharp:
		var h = float(DisplayServer.screen_get_size().y)
		return clampf(h / 1080.0, 0.75, 2.5) * (ui_scale / 100.0)
	var vs = ViewSize()
	var v = clampf(vs.x * 0.40 / 640.0, 0.4, 3.0) * (ui_scale / 100.0)
	if panel.size.y > 0.0:
		v = minf(v, vs.y * 0.92 / panel.size.y)
	return maxf(v, 0.3)

func ClampPanel():
	if sharp:
		return
	var vs = ViewSize()
	var sc = panel.scale.x
	panel.position.x = clampf(panel.position.x, 60.0 - panel.size.x * sc, vs.x - 60.0)
	panel.position.y = clampf(panel.position.y, 0.0, vs.y - 40.0)

func ApplyLayout():
	var sc = CalcScale()
	panel.scale = Vector2(sc, sc)
	panel.modulate.a = opacity / 100.0
	ClampPanel()
	if sharp and win != null:
		panel.position = Vector2.ZERO
		win.size = Vector2i(ceili(panel.size.x * sc), ceili(panel.size.y * sc))
	hud.add_theme_font_size_override("normal_font_size", int(hud_size))
	hud.add_theme_font_size_override("bold_font_size", int(hud_size))
	var h = hud_size * 2.0 + 30.0
	if hud_bottom:
		hud.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		hud.offset_left = 0.0
		hud.offset_right = 0.0
		hud.offset_top = -h - 14.0
		hud.offset_bottom = -14.0
	else:
		hud.set_anchors_preset(Control.PRESET_TOP_WIDE)
		hud.offset_left = 0.0
		hud.offset_right = 0.0
		hud.offset_top = 10.0
		hud.offset_bottom = 10.0 + h

func MenuKeyPressed(code):
	return KEYS[key_idx][1].has(code)

func SetMenu(open):
	if open == IsOpen():
		return
	if sharp:
		win.visible = open
	else:
		panel.visible = open
	ApplyRender()
	if open:
		ApplyLayout()
		if sharp and win.visible:
			win.size = Vector2i(ceili(panel.size.x * panel.scale.x), ceili(panel.size.y * panel.scale.y))
		if unlock_mouse:
			prev_mouse = Input.mouse_mode
			mouse_taken = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		dragging = false
		if mouse_taken:
			Input.mouse_mode = prev_mouse
			mouse_taken = false
		SaveCfg()

func WinInput(event):
	if event is InputEventKey and event.pressed and not event.echo and MenuKeyPressed(event.keycode):
		SetMenu(not IsOpen())
	elif event is InputEventMouseButton and not event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = false

func _input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		if MenuKeyPressed(event.keycode):
			if shot_mode:
				shot_toggle.button_pressed = false
				SetMenu(true)
			else:
				SetMenu(not IsOpen())
			get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton and not event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = false

func TitleInput(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = event.pressed
		if dragging:
			if sharp:
				drag_off = Vector2(DisplayServer.mouse_get_position() - win.position)
			else:
				drag_off = get_viewport().get_mouse_position() - panel.position
	elif event is InputEventMouseMotion and dragging:
		if sharp:
			win.position = DisplayServer.mouse_get_position() - Vector2i(drag_off)
		else:
			panel.position = get_viewport().get_mouse_position() - drag_off
			ClampPanel()

func Valid(n):
	return n != null and is_instance_valid(n) and n.is_inside_tree()

func FindNodes():
	var cs = get_tree().current_scene
	if cs == null:
		return
	var id = cs.get_instance_id()
	if id != scene_id:
		scene_id = id
		rm = null
		ss = null
		hc = null
		da = null
		gs = null
		ih = null
		im = null
		shl = null
	var mp = str(cs.name) == "mp_main"
	if mp:
		if Valid(gs) and Valid(ih):
			return
	elif Valid(rm) and Valid(ss) and Valid(hc) and Valid(da) and Valid(im):
		return
	for n in cs.find_children("*", "", true, false):
		var sc = n.get_script()
		if sc == null:
			continue
		var f = str(sc.resource_path).get_file().get_basename()
		if mp:
			if f == "MP_GameStateManager":
				gs = n
			elif f == "MP_UserInstanceHandler":
				ih = n
			elif f == "MP_ShellLoader":
				shl = n
		elif f == "ItemManager":
			im = n
		elif f == "RoundManager":
			rm = n
		elif f == "ShellSpawner":
			ss = n
		elif f == "HealthCounter":
			hc = n
		elif f == "DealerIntelligence":
			da = n

func LocalProps():
	if not Valid(ih):
		return null
	var arr = ih.get("instance_property_array")
	if arr == null:
		return null
	for p in arr:
		if Valid(p) and bool(p.get("is_active")):
			return p
	return null

func CoopHealth(value):
	var p = LocalProps()
	if p == null:
		return
	var cur = int(p.get("health_current"))
	if cur <= 0:
		return
	var mx = int(p.get("health_on_round_start"))
	if mx < 1:
		mx = 4
	var v = clampi(int(value), 1, mx)
	if cur != v:
		p.set("health_current", v)
		var h = p.get("health_counter")
		if Valid(h):
			h.call("UpdateDisplay")

func CoopSequence():
	if not Valid(gs):
		return null
	var d = gs.get("MAIN_active_sequence_dict")
	if d == null or not d.has("sequence_in_shotgun"):
		return null
	return d["sequence_in_shotgun"]

func CoopDouble():
	var p = LocalProps()
	if p == null:
		return
	if co_double and not co_onehit and bool(p.get("has_turn")) and Valid(gs):
		gs.set("MAIN_barrel_sawed_off", true)
	var arr = ih.get("instance_property_array")
	for q in arr:
		if not Valid(q):
			continue
		var sh = q.get("shotgun")
		if Valid(sh) and bool(q.get("is_shooting")) and int(sh.get("active_shooter_socket_self")) == int(p.get("socket_number")):
			sh.set("active_shooter_shotgun_damage", 10 if co_onehit else 2)

func MaxHealth():
	if Valid(hc):
		var a = hc.get("symbolArray_player")
		if a != null and a.size() > 1:
			return a.size() - 1
	return 6

func ApplyHealth(player, value):
	if not Valid(rm):
		return
	var v = clampi(int(value), 1, MaxHealth())
	var key = "health_player" if player else "health_opponent"
	if int(rm.get(key)) != v:
		rm.set(key, v)
		if Valid(hc):
			hc.call("UpdateDisplay")

func ShellName(a, i):
	if a == null or a.size() <= i:
		return "-"
	return "[color=#ff5050]Live[/color]" if str(a[i]) == "live" else "[color=#5a8cff]Blank[/color]"

func FullText(a):
	if a == null or a.size() == 0:
		return ""
	var t = ""
	var lv = 0
	var bl = 0
	for x in a:
		if str(x) == "live":
			t += "[color=#ff5050]L[/color] "
			lv += 1
		else:
			t += "[color=#5a8cff]B[/color] "
			bl += 1
	return "\n" + t.strip_edges() + "  (" + str(lv) + " Live, " + str(bl) + " Blank)"

func ShellText2(a):
	return "Next: " + ShellName(a, 1) + " - Current: " + ShellName(a, 0)

func ShellText():
	var a = null
	if Valid(ss):
		a = ss.get("sequenceArray")
	return "Next: " + ShellName(a, 1) + " - Current: " + ShellName(a, 0)

func _process(delta):
	if IsOpen() and unlock_mouse and Input.mouse_mode != Input.MOUSE_MODE_VISIBLE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	next_find -= delta
	if next_find <= 0.0:
		next_find = 0.5
		FindNodes()
		if IsOpen() and not dragging:
			ApplyLayout()
	var ready_rm = Valid(rm)
	if ready_rm:
		EnforceShells()
		if dealer_forget and Valid(da):
			da.set("knownShell", "")
			da.set("dealerKnowsShell", false)
			da.set("dealerTarget", "")
			var kn = da.get("sequenceArray_knownShell")
			if kn != null:
				for i in range(kn.size()):
					kn[i] = false
		if skip_intro:
			var pd = rm.get("playerData")
			if pd != null:
				for f in ["hasReadIntroduction", "hasReadItemSwapIntroduction", "hasReadItemDistributionIntro", "hasReadItemDistributionIntro2", "skippingShellDescription", "indicatorShown", "cutterDialogueRead", "seenHint"]:
					pd.set(f, true)
		if sp_pl_freeze:
			ApplyHealth(true, sp_pl_value)
		if sp_dl_freeze:
			ApplyHealth(false, sp_dl_value)
		if sp_double or sp_onehit:
			var holding = false
			var saw = false
			if Valid(da):
				holding = bool(da.get("dealerHoldingShotgun"))
				saw = bool(da.get("usingHandsaw"))
			if holding and not dh_prev:
				rm.set("currentShotgunDamage", 2 if saw else 1)
			elif not holding:
				rm.set("currentShotgunDamage", 10 if sp_onehit else 2)
			dh_prev = holding
		if money_lock and bool(rm.get("doubling")):
			SetMoney(money_value)
	if speed_on:
		if not speed_taken:
			speed_prev = Engine.time_scale
			speed_taken = true
		Engine.time_scale = speed_value
	elif speed_taken:
		Engine.time_scale = speed_prev
		speed_taken = false
	var cam = get_viewport().get_camera_3d()
	if fov_on and cam != null:
		if cam != fov_cam:
			fov_cam = cam
			fov_prev = cam.fov
		cam.fov = fov_value
	elif not fov_on and fov_cam != null:
		if is_instance_valid(fov_cam):
			fov_cam.fov = fov_prev
		fov_cam = null
	var ready_mp = Valid(gs) and Valid(ih)
	role_label.text = RoleText(ready_mp)
	KgPoll()
	KgPingTick(delta)
	HogTick(delta)
	AutoKickTick(delta)
	if ready_mp:
		if co_freeze:
			CoopHealth(co_value)
		EnforceShellsCoop()
		if co_double or co_onehit:
			CoopDouble()
		if co_item_opt.item_count == 0:
			FillMpItems()
	shell_tick -= delta
	if shell_tick <= 0.0:
		shell_tick = 0.1
		var t = ShellText()
		var sa = null
		if Valid(ss):
			sa = ss.get("sequenceArray")
		if sp_full:
			t += FullText(sa)
		shell_label.text = "[center]" + t + "[/center]"
		var ct = "Next: - - Current: -"
		if ready_mp:
			ct = CoopShellText()
		co_label.text = "[center]" + ct + "[/center]"
		var show_sp = sp_show_shells and ready_rm
		var show_co = co_show_shells and ready_mp
		pl_label.text = PlayerText()
		RefreshPlayers()
		RoomTick()
		var itx = InfoText()
		if itx != info_last:
			info_last = itx
			info_label.text = itx
		hud.visible = (show_sp or show_co) and not shot_mode
		if show_co:
			hud.text = "[center]" + ct + "[/center]"
		elif show_sp:
			hud.text = "[center]" + t + "[/center]"
		money_label.text = "Current Money: " + MoneyText()
		status_label.text = ach_status

func St() -> Variant:
	if Engine.has_singleton("Steam"):
		return Engine.get_singleton("Steam")
	return null

func GS() -> Variant:
	return get_node_or_null("/root/GlobalSteam")

func GV() -> Variant:
	return get_node_or_null("/root/GlobalVariables")

func Flash(lbl, msg):
	if lbl == null:
		return
	lbl.text = msg
	await get_tree().create_timer(3.0).timeout
	if is_instance_valid(lbl) and lbl.text == msg:
		lbl.text = ""

func HostOk(lbl):
	if not Valid(gs) or not Valid(ih):
		Flash(lbl, "Not In A Game")
		return false
	if not IsHost():
		Flash(lbl, "Host Only")
		return false
	return true

func Pk() -> Variant:
	if not Valid(ih):
		return null
	return ih.get("packets")

func SendAll(d):
	var pk = Pk()
	if pk == null:
		return
	pk.send_p2p_packet(0, d)
	pk.PipeData(d)

func PlayerEntries():
	var out = []
	var me_id = 0
	var g = GS()
	if g != null:
		me_id = int(g.get("STEAM_ID"))
	var props = {}
	var arr = null
	if Valid(ih):
		arr = ih.get("instance_property_array")
	if arr != null:
		for p in arr:
			if not Valid(p):
				continue
			var nm = str(p.get("user_name"))
			if nm == "" or nm == "empty":
				continue
			props[int(p.get("user_id"))] = p
	var ids = []
	if g != null:
		var members = g.get("LOBBY_MEMBERS")
		if members != null:
			for m in members:
				var id = int(m.get("steam_id", 0))
				if id != 0:
					ids.append([id, str(m.get("steam_name", "?"))])
	if ids.is_empty():
		for k in props.keys():
			ids.append([int(k), str(props[k].get("user_name"))])
	var rest = []
	var mine = null
	for e in ids:
		if e[0] == me_id or (props.has(e[0]) and bool(props[e[0]].get("is_active"))):
			mine = e
		else:
			rest.append(e)
	rest.sort_custom(func(a, b):
		var pa = props.get(a[0], null)
		var pb = props.get(b[0], null)
		var sa = int(pa.get("socket_number")) if pa != null else 99
		var sb2 = int(pb.get("socket_number")) if pb != null else 99
		return sa < sb2)
	var n = 1
	if mine != null:
		out.append([mine[0], str(n) + ". Me", props.get(mine[0], null)])
		n += 1
	for e in rest:
		out.append([e[0], str(n) + ". " + e[1], props.get(e[0], null)])
		n += 1
	return out

func RefreshPlayers():
	var ent = PlayerEntries()
	var sig = ""
	for e in ent:
		sig += str(e[0]) + ":" + str(e[1]) + ";"
	var fresh = []
	for d in player_drops:
		if is_instance_valid(d):
			fresh.append(d)
	player_drops = fresh
	var stale = false
	for d in player_drops:
		if d.item_count != ent.size():
			stale = true
	if sig == player_sig and not stale:
		return
	player_sig = sig
	var idx = 0
	var found = false
	for i in range(ent.size()):
		if ent[i][0] == sel_uid:
			idx = i
			found = true
	if not found and ent.size() > 0:
		sel_uid = ent[0][0]
	for d in player_drops:
		d.clear()
		for e in ent:
			d.add_item(e[1])
			d.set_item_metadata(d.item_count - 1, e[0])
		if ent.size() > 0:
			d.select(idx)

func PickPlayer(i):
	if player_drops.is_empty():
		return
	var m = player_drops[0].get_item_metadata(i)
	if m == null:
		return
	sel_uid = int(m)
	for d in player_drops:
		d.select(i)

func SelectedProps() -> Variant:
	for e in PlayerEntries():
		if e[0] == sel_uid:
			return e[2]
	return null

func KickSelected():
	if not HostOk(tp_status):
		return
	var p = SelectedProps()
	if p == null:
		Flash(tp_status, "Select A Player")
		return
	var g = GS()
	var id = int(p.get("user_id"))
	if g != null and id == int(g.get("STEAM_ID")):
		Flash(tp_status, "You Cannot Kick Yourself")
		return
	var pk = Pk()
	if pk == null:
		return
	var d = {"packet category": "MP_LobbyManager", "packet alias": "kick player", "sent_from": "host", "packet_id": 26, "steam_id": id}
	pk.send_p2p_packet(0, d)
	Flash(tp_status, "Kicked " + str(p.get("user_name")))

func TurnState(lbl) -> Variant:
	if not HostOk(lbl):
		return null
	if bool(gs.get("MAIN_shotgun_loading_in_progress")) or bool(gs.get("MAIN_item_grabbing_in_progress")) or bool(gs.get("MAIN_running_win_routine")):
		Flash(lbl, "Wait For The Round Flow")
		return null
	var cur = int(gs.get("MAIN_active_current_turn_socket"))
	var holder = null
	for p in ih.get("instance_property_array"):
		if Valid(p) and int(p.get("socket_number")) == cur:
			holder = p
	if holder == null or int(holder.get("health_current")) <= 0:
		Flash(lbl, "No Active Turn")
		return null
	for f in ["is_holding_shotgun", "is_shooting", "is_interacting_with_item", "is_on_secondary_interaction", "is_viewing_jammer", "is_stealing_item"]:
		if bool(holder.get(f)):
			Flash(lbl, "Player Is Busy, Try Again")
			return null
	return cur

func PassTurnTo(cur, nxt):
	var d = {"packet category": "MP_RoundManager", "packet alias": "end turn", "sent_from": "host", "packet_id": 14, "from_socket": cur, "passing_next_turn": true, "next_turn_socket": nxt, "shotgun_empty": false, "user_won_game_at_socket": -1, "sockets_to_begin_item_grabbing_on": []}
	SendAll(d)

func StealTurn():
	var cur = TurnState(tp_status)
	if cur == null:
		return
	var me = LocalProps()
	if me == null or int(me.get("health_current")) <= 0:
		Flash(tp_status, "You Are Dead")
		return
	var ms = int(me.get("socket_number"))
	if ms == cur:
		Flash(tp_status, "It Is Already Your Turn")
		return
	PassTurnTo(cur, ms)
	Flash(tp_status, "Turn Stolen")

func SkipTurn():
	var cur = TurnState(tp_status)
	if cur == null:
		return
	var rmn = ih.get("round")
	if rmn == null:
		return
	var nxt = int(rmn.call("GetNextTurn_Socket", cur))
	if nxt == cur:
		Flash(tp_status, "No Other Player")
		return
	PassTurnTo(cur, nxt)
	Flash(tp_status, "Turn Skipped")

func ClearItemsLocal(sock, only_slot = -1):
	var cleared = 0
	if not Valid(gs) or not Valid(ih):
		return cleared
	var inv = gs.get("MAIN_inventory_by_socket")
	if inv == null or inv.size() <= sock:
		return cleared
	var target = null
	for p in ih.get("instance_property_array"):
		if Valid(p) and int(p.get("socket_number")) == sock:
			target = p
	for i in range(inv[sock].size()):
		var dct = inv[sock][i]
		if dct.is_empty() or (only_slot >= 0 and i != only_slot):
			continue
		var inst = dct.get("item_instance")
		gs.call("Global_RemoveItemFromInventory", sock, i)
		if target != null:
			target.user_inventory[i] = {}
			target.user_inventory_instance_array[i] = null
		cleared += 1
		if inst != null and is_instance_valid(inst):
			inst.queue_free()
	return cleared

func ClearSelectedItems():
	if not HostOk(tp_status):
		return
	var p = SelectedProps()
	if p == null:
		Flash(tp_status, "Select A Player")
		return
	if bool(p.get("is_grabbing_items")):
		Flash(tp_status, "Player Is Grabbing Items")
		return
	var sock = int(p.get("socket_number"))
	var n = ClearItemsLocal(sock)
	if n == 0:
		Flash(tp_status, "No Items To Clear")
		return
	KgSend({"cmd": "clear", "sock": sock})
	Flash(tp_status, "Cleared " + str(n) + " Items")

func KgSend(d):
	var st = St()
	var g = GS()
	if st == null or g == null:
		return
	var data = var_to_bytes(d)
	for m in g.get("LOBBY_MEMBERS"):
		var id = int(m.get("steam_id", 0))
		if id != 0 and id != int(g.get("STEAM_ID")):
			st.call("sendP2PPacket", id, data, 2, KG_CH)

func KgTo(id, d):
	var st = St()
	if st == null:
		return
	st.call("sendP2PPacket", id, var_to_bytes(d), 2, KG_CH)

func KgPingTick(delta):
	kg_ping_t -= delta
	if kg_ping_t > 0.0:
		return
	kg_ping_t = 2.0
	KgSend({"cmd": "ping", "t": Time.get_ticks_msec(), "v": KG_VER})

func HasKg(id) -> bool:
	return kg_seen.has(id) and Time.get_ticks_msec() - int(kg_seen[id]) < 7000

func PingText(id):
	if HasKg(id):
		return str(int(round(float(kg_ping[id]) / 5.0) * 5)) + " ms"
	return "-"

func SessionState(id) -> Variant:
	var s = St()
	if s == null or not s.has_method("getP2PSessionState"):
		return null
	var r = s.call("getP2PSessionState", id)
	if r is Dictionary:
		return r
	return null

func ConnText(id):
	var r = SessionState(id)
	if r == null or r.is_empty():
		return "[color=#999999]Unknown[/color]"
	if bool(r.get("using_relay", false)):
		return "Relay"
	return "Direct"

func IpText(id):
	var hidden = "[color=#999999]Hidden By Steam[/color]"
	var r = SessionState(id)
	if r == null:
		return hidden
	var ip = r.get("remote_ip", 0)
	var txt = ""
	if ip is String:
		txt = ip
	elif ip is int and ip != 0:
		txt = str((ip >> 24) & 255) + "." + str((ip >> 16) & 255) + "." + str((ip >> 8) & 255) + "." + str(ip & 255)
	if txt == "" or txt == "0.0.0.0":
		return hidden
	return txt

func HealthText(p):
	if p == null:
		return "-"
	var st = int(p.get("health_on_round_start"))
	if st <= 0:
		return "-"
	return str(int(p.get("health_current"))) + " / " + str(st)

func AliveText(p):
	if p == null:
		return "[color=#999999]Not In Round[/color]"
	if int(p.get("health_on_round_start")) <= 0:
		return "[color=#999999]Not In Round[/color]"
	if int(p.get("health_current")) <= 0:
		return "[color=#ff5050]Dead[/color]"
	return "[color=#6fe0a0]Alive[/color]"

func KgPoll():
	var st = St()
	var g = GS()
	if st == null or g == null:
		return
	var n = 0
	while n < 8:
		n += 1
		var sz = int(st.call("getAvailableP2PPacketSize", KG_CH))
		if sz <= 0:
			return
		var pk = st.call("readP2PPacket", sz, KG_CH)
		if pk == null or not (pk is Dictionary) or pk.is_empty():
			continue
		var from = int(pk.get("steam_id_remote", 0))
		var data = bytes_to_var(pk["data"])
		if not (data is Dictionary):
			continue
		var cmd = str(data.get("cmd", ""))
		if cmd == "ping":
			kg_seen[from] = Time.get_ticks_msec()
			kg_ver[from] = str(data.get("v", "?"))
			KgTo(from, {"cmd": "pong", "t": data.get("t", 0), "v": KG_VER})
			continue
		if cmd == "pong":
			kg_ping[from] = Time.get_ticks_msec() - int(data.get("t", 0))
			kg_seen[from] = Time.get_ticks_msec()
			kg_ver[from] = str(data.get("v", "?"))
			continue
		if from != int(g.get("HOST_ID")) or IsHost():
			continue
		if cmd == "clear":
			ClearItemsLocal(int(data.get("sock", -1)))
		elif cmd == "clear1":
			ClearItemsLocal(int(data.get("sock", -1)), int(data.get("slot", -1)))
		elif cmd == "rounds":
			var gv = GV()
			if gv != null:
				gv.set("debug_round_index_to_end_game_at", int(data.get("n", 3)) - 1)

func RoundInfo() -> String:
	if not Valid(gs):
		return ""
	var ri = int(gs.get("MAIN_active_round_index"))
	if ri < 0:
		return ""
	var t = "Round: " + str(ri + 1)
	var c = Cust()
	if c != null and int(c.get("number_of_rounds", 0)) > 0:
		t += " / " + str(int(c["number_of_rounds"]))
	t += "\n"
	var d = gs.get("MAIN_active_sequence_dict")
	if d == null or not d.has("sequence"):
		return t
	var lv = 0
	var bl = 0
	if IsHost():
		var sq = CoopSequence()
		if sq == null:
			return t
		for x in sq:
			if str(x) == "live":
				lv += 1
			else:
				bl += 1
	else:
		ClientShellText()
		lv = int(sh_left[0])
		bl = int(sh_left[1])
	t += "Shells Left: [color=#ff5050]" + str(lv) + " Live[/color], [color=#5a8cff]" + str(bl) + " Blank[/color]\n"
	return t

func CopyId():
	if sel_uid == 0:
		Flash(info_status, "Select A Player")
		return
	DisplayServer.clipboard_set(str(sel_uid))
	Flash(info_status, "Steam ID Copied")

func InfoText():
	var g = GS()
	if g == null:
		return "Steam Data Not Found"
	var members = g.get("LOBBY_MEMBERS")
	if members == null or members.size() == 0:
		return "Not In A Lobby"
	var host_id = int(g.get("HOST_ID"))
	var me_id = int(g.get("STEAM_ID"))
	var props = {}
	if Valid(ih):
		for p in ih.get("instance_property_array"):
			if Valid(p):
				props[int(p.get("user_id"))] = p
	var t = "Lobby ID: " + str(g.get("LOBBY_ID")) + "\nPlayers: " + str(members.size()) + "\n" + RoundInfo()
	var i = 0
	for m in members:
		i += 1
		var id = int(m.get("steam_id", 0))
		t += "\n[b]" + str(i) + ". " + str(m.get("steam_name", "?")) + "[/b]"
		if id == host_id:
			t += "  [color=#ffd24d]HOST[/color]"
		if id == me_id:
			t += "  [color=#6fe0a0](You)[/color]"
		var pp = props.get(id, null)
		t += "\n    Status: " + AliveText(pp)
		t += "\n    Health: " + HealthText(pp)
		if id == me_id:
			t += "\n    KG Menu: [color=#6fe0a0]Yes[/color]  v" + KG_VER
		else:
			if HasKg(id):
				t += "\n    KG Menu: [color=#6fe0a0]Yes[/color]  v" + str(kg_ver.get(id, "?"))
				t += "\n    Ping: " + PingText(id)
			else:
				t += "\n    KG Menu: [color=#ff5050]No[/color]"
			t += "\n    Connection: " + ConnText(id)
			t += "\n    IP: " + IpText(id)
		t += "\n    Steam ID: " + str(id)
		if props.has(id):
			t += "\n    Seat: " + str(int(props[id].get("socket_number")) + 1)
	return t

func ClientShellText():
	var d = gs.get("MAIN_active_sequence_dict")
	if d == null or not d.has("sequence"):
		return "Waiting For The Load"
	var ln = int(gs.get("MAIN_sequence_length_on_outcome"))
	var sig = str(d["sequence"])
	if sig != sh_sig or ln > sh_last_len:
		sh_sig = sig
		var lv = 0
		var bl = 0
		for x in d["sequence"]:
			if str(x) == "live":
				lv += 1
			else:
				bl += 1
		sh_left = [lv, bl]
		sh_last_len = ln
	elif ln != sh_last_len:
		sh_last_len = ln
		var s = str(gs.get("MAIN_shooter_shell"))
		if s == "live":
			sh_left[0] = maxi(sh_left[0] - 1, 0)
		elif s == "blank":
			sh_left[1] = maxi(sh_left[1] - 1, 0)
	return "Order Hidden By Host - Left: [color=#ff5050]" + str(sh_left[0]) + " Live[/color], [color=#5a8cff]" + str(sh_left[1]) + " Blank[/color]"

func CoopShellText():
	if IsHost():
		var cseq = CoopSequence()
		var t = ShellText2(cseq)
		if co_full:
			t += FullText(cseq)
		return t
	return ClientShellText()

func Cust() -> Variant:
	var g = GV()
	if g == null:
		return null
	var d = g.get("active_match_customization_dictionary")
	if d == null or d.is_empty() or not d.has("round_property_array"):
		return null
	return d

func RoundDict(idx) -> Variant:
	var d = Cust()
	if d == null:
		return null
	for r in d["round_property_array"]:
		if int(r["round_index"]) == idx:
			return r
	return null

func EnsureRounds(n):
	var d = Cust()
	if d == null:
		return
	var arr = d["round_property_array"]
	var guard = 0
	while arr.size() < n and guard < 64:
		guard += 1
		var c = arr[arr.size() - 1].duplicate(true)
		c["round_index"] = arr.size()
		arr.append(c)

func HealthCap():
	var p = LocalProps()
	if p != null:
		var h = p.get("health_counter")
		if Valid(h):
			var a = h.get("ui_charge_array")
			if a != null and a.size() > 0:
				return a.size()
	return 6

func ShellCap():
	if Valid(shl):
		var a = shl.get("shell_instance_array")
		if a != null and a.size() > 0:
			return a.size()
	return 10

func RoomGuard():
	if Cust() == null:
		Flash(room_status, "Not Ready, Join A Game First")
		return false
	if not IsHost():
		Flash(room_status, "Host Only")
		RoomRefresh()
		return false
	return true

func RoomDone():
	var d = Cust()
	var g = GV()
	if d != null and g != null:
		g.set("stashed_match_customization_dictionary", d.duplicate(true))
		room_sig = str(d.hash())
	RoomRefresh()

func RoomRounds(v):
	if room_busy or not RoomGuard():
		return
	var d = Cust()
	var n = maxi(int(v), 1)
	d["number_of_rounds"] = n
	EnsureRounds(mini(n, 64))
	var g = GV()
	if g != null:
		g.set("debug_round_index_to_end_game_at", n - 1)
	if room_round > n - 1:
		room_round = n - 1
	KgSend({"cmd": "rounds", "n": n})
	RoomDone()

func RoomSkip(on):
	if room_busy or not RoomGuard():
		return
	var d = Cust()
	d["skipping_intro"] = on
	var g = GV()
	if g != null:
		g.set("skipping_intro", on)
	RoomDone()

func RoomPickRound(v):
	if room_busy:
		return
	var d = Cust()
	if d == null:
		return
	var n = int(d["number_of_rounds"])
	room_round = clampi(int(v) - 1, 0, maxi(n - 1, 0))
	EnsureRounds(mini(room_round + 1, 64))
	RoomRefresh()

func RoomHealth(v):
	if room_busy or not RoomGuard():
		return
	var r = RoundDict(room_round)
	if r == null:
		return
	var n = int(v)
	if n <= 0:
		r["starting_health"] = -1
	else:
		r["starting_health"] = mini(n, HealthCap())
	RoomDone()

func RoomItem(id, field, v):
	if room_busy or not RoomGuard():
		return
	var r = RoundDict(room_round)
	if r == null:
		return
	for ip in r["item_properties"]:
		if int(ip["item_id"]) == id:
			if field == "is_ingame":
				ip[field] = bool(v)
			else:
				ip[field] = maxi(int(v), 0)
	RoomDone()

func RoomSeq(si, field, v):
	if room_busy or not RoomGuard():
		return
	var r = RoundDict(room_round)
	if r == null:
		return
	for q in r["shell_load_properties"]:
		if int(q["sequence_index"]) != si:
			continue
		var n = int(v)
		if field == "number_of_items":
			q[field] = clampi(n, -1, 8)
		else:
			var other = "number_of_lives" if field == "number_of_blanks" else "number_of_blanks"
			if n < 0:
				q[field] = -1
				q[other] = -1
			else:
				q[field] = n
				if int(q[other]) < 0:
					q[other] = 0
				var cap = ShellCap()
				q[field] = mini(n, maxi(cap - int(q[other]), 0))
				if int(q["number_of_blanks"]) + int(q["number_of_lives"]) == 0:
					q["number_of_blanks"] = 1 if field == "number_of_blanks" else 0
					q["number_of_lives"] = 1 if field == "number_of_lives" else 0
	RoomDone()

func SetSpin(s, v):
	if s == null:
		return
	s.value = v

func RoomRefresh():
	var d = Cust()
	if d == null or room_ctl.is_empty():
		return
	room_busy = true
	room_sig = str(d.hash())
	var n = int(d["number_of_rounds"])
	SetSpin(room_ctl["rounds"], n)
	room_ctl["skip"].button_pressed = bool(d.get("skipping_intro", false))
	room_ctl["round"].max_value = maxi(n, 1)
	SetSpin(room_ctl["round"], room_round + 1)
	room_ctl["health"].max_value = HealthCap()
	var r = RoundDict(room_round)
	if r != null:
		SetSpin(room_ctl["health"], maxi(int(r["starting_health"]), 0))
		for ip in r["item_properties"]:
			var id = int(ip["item_id"])
			if room_ctl.has("pp" + str(id)):
				SetSpin(room_ctl["pp" + str(id)], int(ip["max_per_player"]))
				SetSpin(room_ctl["mt" + str(id)], int(ip["max_on_table"]))
				room_ctl["ig" + str(id)].button_pressed = bool(ip["is_ingame"])
		for q in r["shell_load_properties"]:
			var si = int(q["sequence_index"])
			if room_ctl.has("bl" + str(si)):
				SetSpin(room_ctl["bl" + str(si)], int(q["number_of_blanks"]))
				SetSpin(room_ctl["lv" + str(si)], int(q["number_of_lives"]))
				SetSpin(room_ctl["it" + str(si)], int(q["number_of_items"]))
	room_busy = false

func RoomEnable(on):
	room_host_state = on
	for k in room_ctl:
		var c = room_ctl[k]
		if c is SpinBox:
			c.editable = on
		elif c is CheckButton or c is CheckBox:
			c.disabled = not on

func RoomTick():
	var d = Cust()
	if d == null or room_ctl.is_empty():
		return
	var host = IsHost()
	if room_host_state == null or room_host_state != host:
		RoomEnable(host)
	if host and Valid(gs):
		EnsureRounds(mini(int(gs.get("MAIN_active_round_index")) + 2, 64))
	if str(d.hash()) != room_sig:
		RoomRefresh()

func MiniSpin(parent, key, minv, maxv, cb):
	var s = SpinBox.new()
	s.min_value = minv
	s.max_value = maxv
	s.step = 1
	s.allow_greater = maxv >= 100000
	s.custom_minimum_size = Vector2(96, 0)
	s.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	s.value_changed.connect(cb)
	parent.add_child(s)
	room_ctl[key] = s
	return s

func MiniLabel(parent, text, width, color = Color(0.85, 0.9, 1.0)):
	var l = Label.new()
	l.text = text
	l.custom_minimum_size = Vector2(width, 0)
	l.add_theme_color_override("font_color", color)
	parent.add_child(l)
	return l

func Status(parent):
	var l = Label.new()
	l.add_theme_color_override("font_color", Color(1.0, 0.65, 0.3))
	parent.add_child(l)
	return l

func IsHost():
	var g = get_node_or_null("/root/GlobalSteam")
	if g == null:
		return true
	return g.get("STEAM_ID") == g.get("HOST_ID")

func RoleText(in_mp):
	if not in_mp:
		return "Role: not in a lobby"
	return "Role: Host" if IsHost() else "Role: Client"

func SetShellSp(index, shell):
	pend[index] = shell
	if Valid(ss):
		var a = ss.get("sequenceArray")
		if a != null and a.size() > index:
			a[index] = shell

func EnforceShells():
	if not Valid(ss):
		return
	var a = ss.get("sequenceArray")
	if a == null:
		return
	if a.size() != seq_size:
		seq_size = a.size()
		pend = ["", ""]
	for i in range(2):
		if a.size() <= i:
			continue
		var want = pend[i]
		if lock_shell[i] == 1:
			want = "live"
		elif lock_shell[i] == 2:
			want = "blank"
		if want != "" and str(a[i]) != want:
			a[i] = want

func SetShellCoop(index, shell):
	pend_co[index] = shell
	var a = CoopSequence()
	if a != null and a.size() > index:
		a[index] = shell

func EnforceShellsCoop():
	var a = CoopSequence()
	if a == null:
		return
	if a.size() != seq_size_co:
		seq_size_co = a.size()
		pend_co = ["", ""]
	for i in range(2):
		if a.size() <= i:
			continue
		var want = pend_co[i]
		if lock_co[i] == 1:
			want = "live"
		elif lock_co[i] == 2:
			want = "blank"
		if want != "" and str(a[i]) != want:
			a[i] = want

func GiveItemSp():
	if not Valid(im):
		return
	var name = SP_ITEMS[sp_item_idx]
	var res = null
	for r in im.get("instanceArray"):
		if r != null and str(r.itemName) == name:
			res = r
			break
	if res == null:
		return
	var occ = im.get("gridOccupiedArray")
	var grids = im.get("gridParentArray")
	var free = -1
	for i in range(mini(occ.size(), grids.size())):
		if not occ[i]:
			free = i
			break
	if free < 0:
		return
	var inst = res.instance.instantiate()
	im.get("itemSpawnParent").add_child(inst)
	var ind = inst.get_child(0)
	var inter = inst.get_child(1)
	im.get("items_dynamicIndicatorArray").append(ind)
	im.get("items_dynamicInteractionArray").append(inter)
	ind.set("locationInDynamicArray", im.get("items_dynamicIndicatorArray").size() - 1)
	inst.transform.origin = grids[free].transform.origin + res.pos_offset
	inst.rotation_degrees = grids[free].rotation_degrees + res.rot_offset
	inter.set("isPlayerSide", true)
	inter.set("itemGridIndex", free)
	ind.set("dealerGridIndex", free + 8)
	occ[free] = true
	im.set("numberOfOccupiedGrids", int(im.get("numberOfOccupiedGrids")) + 1)
	if name == "cigarettes":
		im.set("numberOfCigs_player", int(im.get("numberOfCigs_player")) + 1)
	ind.set("interactionAllowed", true)
	inter.set("interactionAllowed", true)

func GiveItemDealer():
	if not Valid(im):
		return
	var name = SP_ITEMS[sp_item_idx]
	var avail = im.get("gridParentArray_enemy_available")
	if avail == null or avail.is_empty():
		return
	var res = null
	for r in im.get("instanceArray_dealer"):
		if r != null and str(r.itemName) == name:
			res = r
			break
	if res == null:
		return
	var inst = res.instance.instantiate()
	var ind = inst.get_child(0)
	ind.set("isDealerItem", true)
	var am = im.get("amounts")
	if am != null:
		for r in am.array_amounts:
			if str(r.itemName) == str(res.itemName):
				r.amount_dealer += 1
				break
	im.get("itemArray_dealer").append(str(res.itemName).to_lower())
	im.get("itemArray_instances_dealer").append(inst)
	im.get("itemSpawnParent").add_child(inst)
	var g = avail[0]
	inst.transform.origin = g.transform.origin + res.pos_offset
	inst.rotation_degrees = g.rotation_degrees + res.rot_offset
	if inst.transform.origin.z > 0:
		ind.set("whichSide", "right")
	else:
		ind.set("whichSide", "left")
	ind.set("dealerGridIndex", g.get_child(0).activeIndex)
	ind.set("dealerGridName", g)
	if name == "cigarettes":
		im.set("numberOfCigs_dealer", int(im.get("numberOfCigs_dealer")) + 1)
	avail.erase(g)
	im.set("numberOfItemsGrabbed_enemy", int(im.get("numberOfItemsGrabbed_enemy")) + 1)

func PlayerText():
	if not Valid(ih):
		return "No lobby"
	var arr = ih.get("instance_property_array")
	if arr == null:
		return "No lobby"
	var t = ""
	for p in arr:
		if not Valid(p):
			continue
		var nm = str(p.get("user_name"))
		if nm == "" or nm == "empty":
			continue
		var items = 0
		for d in p.get("user_inventory"):
			if not d.is_empty():
				items += 1
		var turn = "[color=#ffd24d]> [/color]" if bool(p.get("has_turn")) else "   "
		var me = " (you)" if bool(p.get("is_active")) else ""
		var hp = str(int(p.get("health_current"))) + "/" + str(int(p.get("health_on_round_start")))
		var dead = "  [color=#ff5050]dead[/color]" if int(p.get("health_current")) <= 0 else ""
		t += turn + nm + me + "   HP " + hp + "   Items " + str(items) + dead + "\n"
	if t == "":
		return "No players"
	return t.strip_edges()

func FillMpItems():
	if not Valid(gs):
		return
	var arr = gs.get("MAIN_item_resource_array")
	if arr == null:
		return
	for o in [co_item_opt, fun_item_opt]:
		o.clear()
		for r in arr:
			if r != null:
				o.add_item(str(r.name).capitalize())
				o.set_item_metadata(o.item_count - 1, int(r.id))
		if o.item_count > 0:
			o.select(0)

func FreeSlot(sock) -> int:
	var inv = gs.get("MAIN_inventory_by_socket")
	if inv == null or inv.size() <= sock:
		return -1
	for i in range(inv[sock].size()):
		if inv[sock][i].is_empty():
			return i
	return -1

func GiveCheck(p) -> String:
	if p == null:
		return "Select A Player"
	if int(p.get("health_current")) <= 0:
		return "Player Is Dead"
	if bool(p.get("is_grabbing_items")) or bool(p.get("is_holding_item_to_place")):
		return "Player Is Grabbing Items"
	if bool(gs.get("MAIN_shotgun_loading_in_progress")) or bool(gs.get("MAIN_running_win_routine")) or bool(gs.get("MAIN_item_grabbing_in_progress")):
		return "Wait For The Round Flow"
	if FreeSlot(int(p.get("socket_number"))) < 0:
		return "Inventory Full"
	return ""

func GiveTo(p, id):
	var sock = int(p.get("socket_number"))
	var free = FreeSlot(sock)
	if free < 0:
		return
	var d1 = {"packet category": "MP_UserInstanceProperties", "packet alias": "grab item", "sent_from": "host", "packet_id": 18, "socket_number": sock, "item_id": id}
	SendAll(d1)
	await get_tree().create_timer(1.0).timeout
	if not Valid(gs) or not Valid(p):
		return
	var d2 = {"packet category": "MP_UserInstanceProperties", "packet alias": "place item", "sent_from": "host", "packet_id": 20, "socket_number": sock, "local_grid_index": free, "is_last_item": false, "sockets_ending_item_grabbing": []}
	SendAll(d2)
	var cnt = p.get("user_inventory_count_by_item_id")
	if cnt != null and cnt.size() > id:
		cnt[id] += 1
	var gc = gs.get("global_item_count_on_table_by_id")
	if gc != null and gc.size() > id:
		gc[id] += 1
	if bool(p.get("is_active")):
		await get_tree().create_timer(0.2).timeout
		var im = p.get("item_manager")
		if Valid(im):
			im.call("SetIntakeCollider", false)
			im.call("SetGridColliders", false)

func ItemIds() -> Array:
	var out = []
	for i in range(co_item_opt.item_count):
		out.append(int(co_item_opt.get_item_metadata(i)))
	return out

func GiveItemCoop():
	if not HostOk(co_status):
		return
	if co_item_opt.item_count == 0 or co_item_opt.selected < 0:
		return
	var p = SelectedProps()
	var err = GiveCheck(p)
	if err != "":
		Flash(co_status, err)
		return
	await GiveTo(p, int(co_item_opt.get_item_metadata(co_item_opt.selected)))
	Flash(co_status, "Item Given")

func FunBegin() -> bool:
	if not HostOk(tp_status):
		return false
	if fun_busy:
		Flash(tp_status, "Please Wait, Still Working")
		return false
	if co_item_opt.item_count == 0:
		Flash(tp_status, "Items Not Loaded Yet")
		return false
	return true

func AlivePlayers() -> Array:
	var out = []
	for e in PlayerEntries():
		if e[2] == null:
			continue
		if int(e[2].get("health_current")) > 0:
			out.append(e[2])
	return out

func FunGiveAll(random_item):
	if not FunBegin():
		return
	var ids = ItemIds()
	var fixed = -1
	if not random_item:
		if fun_item_opt.selected < 0:
			return
		fixed = int(fun_item_opt.get_item_metadata(fun_item_opt.selected))
	fun_busy = true
	var done = 0
	var skipped = 0
	for p in AlivePlayers():
		if not Valid(p) or GiveCheck(p) != "":
			skipped += 1
			continue
		var id = fixed
		if random_item:
			id = ids[randi() % ids.size()]
		await GiveTo(p, id)
		done += 1
	fun_busy = false
	var msg = "Gave " + str(done) + " Items"
	if skipped > 0:
		msg += ", Skipped " + str(skipped)
	Flash(tp_status, msg)

func FunRandomToSelected():
	if not FunBegin():
		return
	var p = SelectedProps()
	var err = GiveCheck(p)
	if err != "":
		Flash(tp_status, err)
		return
	var ids = ItemIds()
	fun_busy = true
	await GiveTo(p, ids[randi() % ids.size()])
	fun_busy = false
	Flash(tp_status, "Random Item Given")

func FunFillInventory():
	if not FunBegin():
		return
	var p = SelectedProps()
	var err = GiveCheck(p)
	if err != "":
		Flash(tp_status, err)
		return
	var ids = ItemIds()
	fun_busy = true
	var n = 0
	while n < 8 and Valid(p) and GiveCheck(p) == "":
		await GiveTo(p, ids[randi() % ids.size()])
		n += 1
	fun_busy = false
	Flash(tp_status, "Gave " + str(n) + " Items")

func FunGiveTurnSelected():
	var cur = TurnState(tp_status)
	if cur == null:
		return
	var p = SelectedProps()
	if p == null:
		Flash(tp_status, "Select A Player")
		return
	if int(p.get("health_current")) <= 0:
		Flash(tp_status, "Player Is Dead")
		return
	var s = int(p.get("socket_number"))
	if s == cur:
		Flash(tp_status, "Already Their Turn")
		return
	PassTurnTo(cur, s)
	Flash(tp_status, "Turn Given To " + str(p.get("user_name")))

func FunClearAll():
	if not HostOk(tp_status):
		return
	var total = 0
	var skipped = 0
	for e in PlayerEntries():
		var p = e[2]
		if p == null:
			continue
		if bool(p.get("is_grabbing_items")):
			skipped += 1
			continue
		var sock = int(p.get("socket_number"))
		var n = ClearItemsLocal(sock)
		if n > 0:
			total += n
			KgSend({"cmd": "clear", "sock": sock})
	if total == 0 and skipped == 0:
		Flash(tp_status, "No Items To Clear")
		return
	var msg = "Cleared " + str(total) + " Items"
	if skipped > 0:
		msg += ", Skipped " + str(skipped)
	Flash(tp_status, msg)

func KickId(id):
	var pk = Pk()
	if pk == null:
		return
	pk.send_p2p_packet(0, {"packet category": "MP_LobbyManager", "packet alias": "kick player", "sent_from": "host", "packet_id": 26, "steam_id": id})

func DeadKickable(p) -> bool:
	return int(p.get("health_on_round_start")) > 0 and int(p.get("health_current")) <= 0 and p.get("is_being_revived") != true

func KickDead():
	if not HostOk(tp_status):
		return
	var g = GS()
	var n = 0
	for e in PlayerEntries():
		if g != null and int(e[0]) == int(g.get("STEAM_ID")):
			continue
		if e[2] != null and DeadKickable(e[2]):
			KickId(int(e[0]))
			n += 1
	if n == 0:
		Flash(tp_status, "No Dead Players")
	else:
		Flash(tp_status, "Kicked " + str(n) + " Dead Players")

func SetAutoKick(on):
	auto_kick = on
	if on and not HostOk(tp_status):
		auto_kick = false
		if ak_btn != null:
			ak_btn.set_pressed_no_signal(false)
		return
	dead_since.clear()
	Flash(tp_status, "Auto Kick On" if on else "Auto Kick Off")

func AutoKickTick(delta):
	if not auto_kick:
		return
	ak_t -= delta
	if ak_t > 0.0:
		return
	ak_t = 0.5
	var g = GS()
	if g == null or not Valid(gs) or not Valid(ih) or not IsHost():
		return
	var now = Time.get_ticks_msec()
	for e in PlayerEntries():
		var id = int(e[0])
		if id == int(g.get("STEAM_ID")):
			continue
		if e[2] != null and DeadKickable(e[2]):
			if not dead_since.has(id):
				dead_since[id] = now
			elif now - int(dead_since[id]) >= 4000:
				KickId(id)
				dead_since.erase(id)
		else:
			dead_since.erase(id)

func SetHog(on):
	hog = on
	if on and not HostOk(tp_status):
		hog = false
		if hog_btn != null:
			hog_btn.set_pressed_no_signal(false)
		return
	hog_t = 0.0
	Flash(tp_status, "Turn Hog On" if on else "Turn Hog Off")

func HogTick(delta):
	if not hog:
		return
	hog_t -= delta
	if hog_t > 0.0:
		return
	hog_t = 0.6
	if not Valid(gs) or not Valid(ih) or not IsHost():
		return
	var cur = TurnState(null)
	if cur == null:
		return
	var me = LocalProps()
	if me == null or int(me.get("health_current")) <= 0:
		return
	var ms = int(me.get("socket_number"))
	if ms == cur:
		return
	PassTurnTo(cur, ms)
	hog_t = 2.0

func FunRoulette():
	if not FunBegin():
		return
	var p = SelectedProps()
	var err = GiveCheck(p)
	if err != "":
		Flash(tp_status, err)
		return
	var victims = []
	var inv = gs.get("MAIN_inventory_by_socket")
	for q in AlivePlayers():
		if q == p or bool(q.get("is_grabbing_items")):
			continue
		var sk = int(q.get("socket_number"))
		if inv == null or inv.size() <= sk:
			continue
		for i in range(inv[sk].size()):
			if not inv[sk][i].is_empty():
				victims.append([sk, i, str(q.get("user_name"))])
	var ids = ItemIds()
	fun_busy = true
	await GiveTo(p, ids[randi() % ids.size()])
	var msg = "Item Given To " + str(p.get("user_name"))
	if not victims.is_empty() and Valid(gs):
		var v = victims[randi() % victims.size()]
		if ClearItemsLocal(v[0], v[1]) > 0:
			KgSend({"cmd": "clear1", "sock": v[0], "slot": v[1]})
			msg += ", Removed One From " + v[2]
	fun_busy = false
	Flash(tp_status, msg)

func FunRandomTurn():
	var cur = TurnState(tp_status)
	if cur == null:
		return
	var opts = []
	for p in AlivePlayers():
		if int(p.get("socket_number")) != cur:
			opts.append(int(p.get("socket_number")))
	if opts.is_empty():
		Flash(tp_status, "No Other Player")
		return
	PassTurnTo(cur, opts[randi() % opts.size()])
	Flash(tp_status, "Turn Spun")

func MoneyText():
	if Valid(rm) and bool(rm.get("doubling")):
		return str(int(rm.get("prevscore")))
	return "0"

func SetMoney(v):
	if not Valid(rm):
		return
	var n = int(v)
	rm.set("prevscore", n)
	rm.set("endscore", n)
	rm.set("double_or_nothing_score", n)

func UnlockAll():
	var st = null
	if Engine.has_singleton("Steam"):
		st = Engine.get_singleton("Steam")
	if st == null:
		ach_status = "Steam not found"
		return
	for a in ACH:
		st.call("setAchievement", a)
	st.call("storeStats")
	ach_status = "Unlocked " + str(ACH.size()) + " achievements"

func StyleBox(color):
	var s = StyleBoxFlat.new()
	s.bg_color = color
	s.set_corner_radius_all(6)
	s.content_margin_left = 10
	s.content_margin_right = 10
	s.content_margin_top = 6
	s.content_margin_bottom = 6
	return s

func Flat(radius, mx, my):
	var s = StyleBoxFlat.new()
	s.set_corner_radius_all(radius)
	s.content_margin_left = mx
	s.content_margin_right = mx
	s.content_margin_top = my
	s.content_margin_bottom = my
	return s

func MakeShared():
	sb["panel"] = Flat(10, 12, 10)
	sb["panel"].set_border_width_all(1)
	sb["card"] = Flat(8, 12, 9)
	sb["card"].border_width_left = 3
	sb["btn"] = Flat(7, 10, 8)
	sb["btn_h"] = Flat(7, 10, 8)
	sb["btn_p"] = Flat(7, 10, 8)
	sb["tab_sel"] = Flat(7, 7, 8)
	sb["tab_sel"].corner_radius_bottom_left = 0
	sb["tab_sel"].corner_radius_bottom_right = 0
	sb["tab_sel"].border_width_bottom = 3
	sb["tab_uns"] = Flat(7, 7, 8)
	sb["tab_uns"].corner_radius_bottom_left = 0
	sb["tab_uns"].corner_radius_bottom_right = 0
	sb["tab_hov"] = Flat(7, 7, 8)
	sb["tab_hov"].corner_radius_bottom_left = 0
	sb["tab_hov"].corner_radius_bottom_right = 0
	sb["drop"] = Flat(5, 10, 6)
	sb["drop_h"] = Flat(5, 10, 6)
	sb["slider"] = Flat(4, 0, 3)
	sb["fill"] = Flat(4, 0, 3)
	ApplyTheme()

func ApplyTheme():
	var t = THEMES[theme_idx]
	var h = float(t[1])
	var sat = float(t[2])
	var acc = Color.from_hsv(h, sat, 1.0)
	var low = sat * 0.55
	sb["panel"].bg_color = Color.from_hsv(h, low, 0.11, 0.97)
	sb["panel"].border_color = Color.from_hsv(h, low, 0.40)
	sb["card"].bg_color = Color.from_hsv(h, low, 0.18)
	sb["card"].border_color = acc
	sb["btn"].bg_color = Color.from_hsv(h, sat, 0.85)
	sb["btn_h"].bg_color = Color.from_hsv(h, sat * 0.85, 1.0)
	sb["btn_p"].bg_color = Color.from_hsv(h, sat, 0.6)
	sb["tab_sel"].bg_color = Color.from_hsv(h, low, 0.22)
	sb["tab_sel"].border_color = acc
	sb["tab_uns"].bg_color = Color.from_hsv(h, low, 0.13)
	sb["tab_hov"].bg_color = Color.from_hsv(h, low, 0.18)
	sb["drop"].bg_color = Color.from_hsv(h, low, 0.26)
	sb["drop_h"].bg_color = Color.from_hsv(h, low + 0.1, 0.40)
	sb["slider"].bg_color = Color.from_hsv(h, low, 0.30)
	sb["fill"].bg_color = acc
	for n in acc_nodes:
		if is_instance_valid(n):
			n.add_theme_color_override("font_color", acc)

func AddToggle(parent, text, initial, cb, key = ""):
	var c = CheckButton.new()
	if key != "":
		ctl[key] = c
	c.text = text
	c.button_pressed = initial
	c.toggled.connect(cb)
	c.focus_mode = Control.FOCUS_NONE
	parent.add_child(c)
	return c

func AddButton(parent, text, cb):
	var b = Button.new()
	b.text = text
	b.pressed.connect(cb)
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_stylebox_override("normal", sb["btn"])
	b.add_theme_stylebox_override("hover", sb["btn_h"])
	b.add_theme_stylebox_override("pressed", sb["btn_p"])
	parent.add_child(b)
	return b

func AddSpin(parent, text, minv, maxv, initial, cb, key = ""):
	var row = HBoxContainer.new()
	var l = Label.new()
	l.text = text
	l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var s = SpinBox.new()
	s.min_value = minv
	s.max_value = maxv
	s.step = 1
	s.value = initial
	s.custom_minimum_size = Vector2(120, 0)
	s.value_changed.connect(cb)
	row.add_child(l)
	row.add_child(s)
	parent.add_child(row)
	if key != "":
		ctl[key] = s
	return s

func Head(parent, text):
	var l = Label.new()
	l.text = text.to_upper()
	l.add_theme_color_override("font_color", Color(0.4, 0.7, 1.0))
	parent.add_child(l)

func AddSlider(parent, text, minv, maxv, initial, suffix, cb, key = ""):
	var row = HBoxContainer.new()
	var l = Label.new()
	l.text = text
	l.custom_minimum_size = Vector2(110, 0)
	var vl = Label.new()
	vl.custom_minimum_size = Vector2(52, 0)
	vl.text = str(int(initial)) + suffix
	vl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	var sl = HSlider.new()
	sl.min_value = minv
	sl.max_value = maxv
	sl.step = 1
	sl.value = initial
	sl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	sl.focus_mode = Control.FOCUS_NONE
	sl.value_changed.connect(func(v):
		vl.text = str(int(v)) + suffix
		cb.call(v))
	row.add_child(l)
	row.add_child(sl)
	row.add_child(vl)
	parent.add_child(row)
	if key != "":
		ctl[key] = sl
	return sl

func Page(tabs, name):
	var sc = ScrollContainer.new()
	sc.name = name
	sc.custom_minimum_size = Vector2(0, 640)
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	var v = VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 4)
	sc.add_child(v)
	tabs.add_child(sc)
	return v

func Accent():
	var t = THEMES[theme_idx]
	return Color.from_hsv(float(t[1]), float(t[2]), 1.0)

func MakeTheme():
	var th = Theme.new()
	th.set_stylebox("tab_selected", "TabContainer", sb["tab_sel"])
	th.set_stylebox("tab_unselected", "TabContainer", sb["tab_uns"])
	th.set_stylebox("tab_hovered", "TabContainer", sb["tab_hov"])
	th.set_stylebox("tab_disabled", "TabContainer", sb["tab_uns"])
	th.set_stylebox("panel", "TabContainer", StyleBoxEmpty.new())
	th.set_stylebox("slider", "HSlider", sb["slider"])
	th.set_stylebox("grabber_area", "HSlider", sb["fill"])
	th.set_stylebox("grabber_area_highlight", "HSlider", sb["fill"])
	th.set_color("font_selected_color", "TabContainer", Color(1, 1, 1))
	th.set_color("font_unselected_color", "TabContainer", Color(0.66, 0.7, 0.8))
	th.set_color("font_hovered_color", "TabContainer", Color(0.95, 0.97, 1))
	th.set_font_size("font_size", "TabContainer", 16)
	th.set_font_size("font_size", "Label", 15)
	th.set_font_size("font_size", "Button", 15)
	th.set_font_size("font_size", "CheckButton", 15)
	th.set_font_size("font_size", "OptionButton", 15)
	th.set_constant("separation", "VBoxContainer", 7)
	th.set_constant("separation", "HBoxContainer", 8)
	return th

func Card(parent, title, note = ""):
	var pc = PanelContainer.new()
	pc.add_theme_stylebox_override("panel", sb["card"])
	var v = VBoxContainer.new()
	pc.add_child(v)
	var l = Label.new()
	l.text = title.to_upper()
	l.add_theme_color_override("font_color", Accent())
	acc_nodes.append(l)
	l.add_theme_font_size_override("font_size", 14)
	if note != "":
		var h = HBoxContainer.new()
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		h.add_child(l)
		var n = Label.new()
		n.text = note
		n.add_theme_color_override("font_color", Color(1.0, 0.7, 0.25))
		n.add_theme_font_size_override("font_size", 12)
		h.add_child(n)
		v.add_child(h)
	else:
		v.add_child(l)
	parent.add_child(pc)
	return v

func AddOption(parent, text, items, initial, cb):
	var row = HBoxContainer.new()
	var l = Label.new()
	l.text = text
	l.custom_minimum_size = Vector2(120, 0)
	l.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	var o = Drop.new()
	o.setup(self)
	for it in items:
		o.add_item(it)
	o.select(initial)
	o.item_selected.connect(cb)
	row.add_child(l)
	row.add_child(o)
	parent.add_child(row)
	return o

func AddPair(parent, text_a, cb_a, text_b, cb_b):
	var row = HBoxContainer.new()
	var a = AddButton(row, text_a, cb_a)
	var b = AddButton(row, text_b, cb_b)
	a.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	parent.add_child(row)

func ShellCard(page, setter, host_note):
	var c = Card(page, "Change Shells", host_note)
	var l1 = Label.new()
	l1.text = "Current Shell"
	c.add_child(l1)
	AddPair(c, "Live", func(): setter.call(0, "live"), "Blank", func(): setter.call(0, "blank"))
	var l2 = Label.new()
	l2.text = "Next Shell"
	c.add_child(l2)
	AddPair(c, "Live", func(): setter.call(1, "live"), "Blank", func(): setter.call(1, "blank"))
	var lk = lock_shell if host_note == "" else lock_co
	AddOption(c, "Lock Current", ["Off", "Live", "Blank"], 0, func(i): lk[0] = i)
	AddOption(c, "Lock Next", ["Off", "Live", "Blank"], 0, func(i): lk[1] = i)

func BuildUi():
	ui_layer = CanvasLayer.new()
	ui_layer.layer = 128
	add_child(ui_layer)

	hud = RichTextLabel.new()
	hud.bbcode_enabled = true
	hud.fit_content = false
	hud.scroll_active = false
	hud.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud.visible = false
	hud.add_theme_constant_override("outline_size", 6)
	hud.add_theme_color_override("font_outline_color", Color(0, 0, 0, 1))
	ui_layer.add_child(hud)

	panel = PanelContainer.new()
	panel.theme = MakeTheme()
	panel.add_theme_stylebox_override("panel", sb["panel"])
	panel.position = panel_pos
	panel.custom_minimum_size = Vector2(PANEL_W, 0)
	if sharp:
		get_tree().root.gui_embed_subwindows = false
		win = Window.new()
		win.borderless = true
		win.unresizable = true
		win.always_on_top = true
		win.visible = false
		win.size = Vector2i(400, 300)
		win.position = DisplayServer.screen_get_position() + Vector2i(40, 40)
		win.close_requested.connect(func(): SetMenu(false))
		win.window_input.connect(WinInput)
		add_child(win)
		win.add_child(panel)
	else:
		panel.visible = false
		ui_layer.add_child(panel)

	var root = VBoxContainer.new()
	panel.add_child(root)
	var bar = HBoxContainer.new()
	root.add_child(bar)
	var title = Label.new()
	title.text = TITLE
	title.add_theme_font_size_override("font_size", 19)
	title.add_theme_color_override("font_color", Color(1, 1, 1))
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.mouse_filter = Control.MOUSE_FILTER_STOP
	title.mouse_default_cursor_shape = Control.CURSOR_MOVE
	title.gui_input.connect(TitleInput)
	bar.add_child(title)
	var xb = Button.new()
	xb.text = "X"
	xb.focus_mode = Control.FOCUS_NONE
	xb.custom_minimum_size = Vector2(32, 0)
	xb.add_theme_stylebox_override("normal", StyleBox(Color(0.75, 0.2, 0.2)))
	xb.add_theme_stylebox_override("hover", StyleBox(Color(0.92, 0.3, 0.3)))
	xb.add_theme_stylebox_override("pressed", StyleBox(Color(0.55, 0.12, 0.12)))
	xb.pressed.connect(func(): SetMenu(false))
	bar.add_child(xb)
	root.add_child(HSeparator.new())

	var tabs = TabContainer.new()
	tabs.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root.add_child(tabs)

	var sp = Page(tabs, "Singleplayer")
	var c = Card(sp, "LocalPlayer Health")
	AddSpin(c, "Health", 1, 8, sp_pl_value, func(v): sp_pl_value = int(v), "sp_pl_val")
	AddToggle(c, "Freeze Health", false, func(on): sp_pl_freeze = on, "sp_pl_freeze")
	AddButton(c, "Set Health Once", func(): ApplyHealth(true, sp_pl_value))
	c = Card(sp, "Dealer Health")
	AddSpin(c, "Health", 1, 8, sp_dl_value, func(v): sp_dl_value = int(v), "sp_dl_val")
	AddToggle(c, "Freeze Health", false, func(on): sp_dl_freeze = on, "sp_dl_freeze")
	AddButton(c, "Set Health Once", func(): ApplyHealth(false, sp_dl_value))
	c = Card(sp, "Shells")
	AddToggle(c, "Show The Next Shells", false, func(on): sp_show_shells = on, "sp_shells")
	AddToggle(c, "Show Full Sequence", false, func(on): sp_full = on, "sp_full")
	shell_label = RichTextLabel.new()
	shell_label.bbcode_enabled = true
	shell_label.fit_content = true
	shell_label.scroll_active = false
	shell_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.add_child(shell_label)
	ShellCard(sp, SetShellSp, "")
	c = Card(sp, "Damage")
	AddToggle(c, "Always Double Damage", false, func(on): sp_double = on, "sp_double")
	AddToggle(c, "One Hit (10 Damage)", false, func(on): sp_onehit = on, "sp_onehit")
	c = Card(sp, "Dealer")
	AddToggle(c, "Dealer Forgets Shell", false, func(on): dealer_forget = on, "sp_forget")
	c = Card(sp, "Item Giver")
	AddOption(c, "Item", SP_ITEMS, sp_item_idx, func(i): sp_item_idx = i)
	AddPair(c, "Give To Me", func(): GiveItemSp(), "Give To Dealer", func(): GiveItemDealer())

	var co = Page(tabs, "Co-op")
	role_label = Label.new()
	role_label.add_theme_color_override("font_color", Color(0.6, 0.9, 0.6))
	co.add_child(role_label)
	c = Card(co, "Player List")
	pl_label = RichTextLabel.new()
	pl_label.bbcode_enabled = true
	pl_label.fit_content = true
	pl_label.scroll_active = false
	pl_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.add_child(pl_label)
	c = Card(co, "LocalPlayer Health")
	AddSpin(c, "Health", 1, 8, co_value, func(v): co_value = int(v), "co_val")
	AddToggle(c, "Freeze Health", false, func(on): co_freeze = on, "co_freeze")
	AddButton(c, "Set Health Once", func(): CoopHealth(co_value))
	c = Card(co, "Shells")
	AddToggle(c, "Show The Next Shells", false, func(on): co_show_shells = on, "co_shells")
	AddToggle(c, "Show Full Sequence", false, func(on): co_full = on, "co_full")
	co_label = RichTextLabel.new()
	co_label.bbcode_enabled = true
	co_label.fit_content = true
	co_label.scroll_active = false
	co_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.add_child(co_label)
	ShellCard(co, SetShellCoop, "Host-Only")
	c = Card(co, "Damage", "Host-Only")
	AddToggle(c, "Always Double Damage", false, func(on): co_double = on, "co_double")
	AddToggle(c, "One Hit (10 Damage)", false, func(on): co_onehit = on, "co_onehit")
	c = Card(co, "Item Giver", "Host-Only")
	player_drops.append(AddOption(c, "Select Player", [], 0, func(i): PickPlayer(i)))
	co_item_opt = AddOption(c, "Item", [], 0, func(i): pass)
	AddButton(c, "Give Item", func(): GiveItemCoop())
	co_status = Status(c)

	var rs = Page(tabs, "Room Settings")
	room_status = Status(rs)
	c = Card(rs, "Match", "Host-Only")
	var row = HBoxContainer.new()
	MiniLabel(row, "Number Of Rounds", 200)
	MiniSpin(row, "rounds", 1, 999999999, func(v): RoomRounds(v))
	c.add_child(row)
	var sk = CheckButton.new()
	sk.text = "Skip Intro"
	sk.focus_mode = Control.FOCUS_NONE
	sk.toggled.connect(func(on): RoomSkip(on))
	c.add_child(sk)
	room_ctl["skip"] = sk
	var nl = Label.new()
	nl.text = "Changes apply from the next round or shotgun load"
	nl.add_theme_color_override("font_color", Color(0.7, 0.75, 0.85))
	c.add_child(nl)
	c = Card(rs, "Editing Round")
	row = HBoxContainer.new()
	MiniLabel(row, "Round", 200)
	MiniSpin(row, "round", 1, 999999999, func(v): RoomPickRound(v))
	c.add_child(row)
	c = Card(rs, "Starting Health")
	row = HBoxContainer.new()
	MiniLabel(row, "Health (0 = Random)", 200)
	MiniSpin(row, "health", 0, 6, func(v): RoomHealth(v))
	c.add_child(row)
	c = Card(rs, "Item Distribution")
	row = HBoxContainer.new()
	MiniLabel(row, "Item", 120, Color(0.6, 0.7, 0.9))
	MiniLabel(row, "Per Player", 96, Color(0.6, 0.7, 0.9))
	MiniLabel(row, "On Table", 96, Color(0.6, 0.7, 0.9))
	MiniLabel(row, "On", 40, Color(0.6, 0.7, 0.9))
	c.add_child(row)
	for it in [[1, "Handsaw"], [2, "Magnifying Glass"], [3, "Jammer"], [4, "Cigarettes"], [5, "Beer"], [6, "Burner Phone"], [8, "Adrenaline"], [9, "Inverter"], [10, "Remote"]]:
		var iid = it[0]
		row = HBoxContainer.new()
		MiniLabel(row, it[1], 120)
		MiniSpin(row, "pp" + str(iid), 0, 999999999, func(v): RoomItem(iid, "max_per_player", v))
		MiniSpin(row, "mt" + str(iid), 0, 999999999, func(v): RoomItem(iid, "max_on_table", v))
		var ig = CheckBox.new()
		ig.focus_mode = Control.FOCUS_NONE
		ig.custom_minimum_size = Vector2(40, 0)
		ig.toggled.connect(func(on): RoomItem(iid, "is_ingame", on))
		row.add_child(ig)
		room_ctl["ig" + str(iid)] = ig
		c.add_child(row)
	c = Card(rs, "Shell Sequences")
	var sn = Label.new()
	sn.text = "-1 = Random. Blanks plus Lives is capped by the table's shell slots, Items by 8"
	sn.add_theme_color_override("font_color", Color(0.7, 0.75, 0.85))
	c.add_child(sn)
	row = HBoxContainer.new()
	MiniLabel(row, "Seq", 50, Color(0.6, 0.7, 0.9))
	MiniLabel(row, "Blanks", 96, Color(0.6, 0.7, 0.9))
	MiniLabel(row, "Lives", 96, Color(0.6, 0.7, 0.9))
	MiniLabel(row, "Items", 96, Color(0.6, 0.7, 0.9))
	c.add_child(row)
	for si in range(4):
		var qi = si
		row = HBoxContainer.new()
		MiniLabel(row, str(si + 1), 50)
		MiniSpin(row, "bl" + str(si), -1, 100, func(v): RoomSeq(qi, "number_of_blanks", v))
		MiniSpin(row, "lv" + str(si), -1, 100, func(v): RoomSeq(qi, "number_of_lives", v))
		MiniSpin(row, "it" + str(si), -1, 8, func(v): RoomSeq(qi, "number_of_items", v))
		c.add_child(row)

	var tp = Page(tabs, "Troll")
	c = Card(tp, "Select Player", "Host-Only")
	player_drops.append(AddOption(c, "Player", [], 0, func(i): PickPlayer(i)))
	c = Card(tp, "Item Party", "Host-Only")
	fun_item_opt = AddOption(c, "Item", [], 0, func(i): pass)
	AddPair(c, "Give Item To Everyone", func(): FunGiveAll(false), "Random Item To Everyone", func(): FunGiveAll(true))
	AddPair(c, "Random Item To Selected", func(): FunRandomToSelected(), "Fill Selected Inventory", func(): FunFillInventory())
	AddButton(c, "Item Roulette (Give One, Remove One)", func(): FunRoulette())
	c = Card(tp, "Turn Games", "Host-Only")
	AddPair(c, "Give Turn To Selected", func(): FunGiveTurnSelected(), "Spin The Turn", func(): FunRandomTurn())
	AddPair(c, "Steal Turn", func(): StealTurn(), "Skip Turn", func(): SkipTurn())
	hog_btn = AddToggle(c, "Turn Hog (Keep The Turn On Me)", false, func(on): SetHog(on))
	c = Card(tp, "Players", "Host-Only")
	AddPair(c, "Clear Selected Items", func(): ClearSelectedItems(), "Kick Selected", func(): KickSelected())
	AddButton(c, "Clear Everyone's Items", func(): FunClearAll())
	AddButton(c, "Kick Dead Players", func(): KickDead())
	ak_btn = AddToggle(c, "Auto Kick Dead Players", false, func(on): SetAutoKick(on))
	tp_status = Status(tp)

	var ip = Page(tabs, "Information")
	c = Card(ip, "Lobby")
	info_label = RichTextLabel.new()
	info_label.bbcode_enabled = true
	info_label.fit_content = true
	info_label.scroll_active = false
	info_label.selection_enabled = true
	info_label.mouse_filter = Control.MOUSE_FILTER_PASS
	c.add_child(info_label)
	c = Card(ip, "Copy")
	player_drops.append(AddOption(c, "Player", [], 0, func(i): PickPlayer(i)))
	AddButton(c, "Copy Steam ID", func(): CopyId())
	info_status = Status(ip)

	var ms = Page(tabs, "Misc")
	c = Card(ms, "Intro", "Singleplayer")
	AddToggle(c, "Skip Intro", false, func(on): skip_intro = on, "skip_intro")
	c = Card(ms, "Camera")
	AddToggle(c, "Enable FOV", false, func(on): fov_on = on, "fov_on")
	AddSlider(c, "FOV", 30, 140, 75, "", func(v): fov_value = float(v), "fov_val")
	c = Card(ms, "Screenshot Mode")
	shot_toggle = AddToggle(c, "Hide Menu And Text", false, func(on):
		shot_mode = on
		if on:
			SetMenu(false))
	var sl = Label.new()
	sl.text = "Press the menu key to come back"
	sl.add_theme_color_override("font_color", Color(0.7, 0.75, 0.85))
	c.add_child(sl)
	c = Card(ms, "Game Speed")
	AddToggle(c, "Enable Game Speed", false, func(on): speed_on = on, "speed_on")
	AddSlider(c, "Speed", 1, 100, 1, "x", func(v): speed_value = float(v), "speed_val")
	c = Card(ms, "Achievements")
	AddButton(c, "Unlock All Achievements", func(): UnlockAll())
	status_label = Label.new()
	status_label.add_theme_color_override("font_color", Color(1, 0.85, 0.2))
	c.add_child(status_label)
	c = Card(ms, "Double Or Nothing")
	money_label = Label.new()
	money_label.add_theme_color_override("font_color", Color(1, 0.85, 0.2))
	c.add_child(money_label)
	AddSpin(c, "Money", 0, 999999999999, money_value, func(v): money_value = v, "money_val")
	AddToggle(c, "Lock Money", false, func(on): money_lock = on, "money_lock")
	AddButton(c, "Set Money Once", func(): SetMoney(money_value))

	var st = Page(tabs, "Settings")
	c = Card(st, "Menu")
	AddSlider(c, "UI Scale", 50, 200, ui_scale, "%", func(v):
		ui_scale = v
		ApplyLayout()
		SaveCfg())
	AddSlider(c, "Opacity", 30, 100, opacity, "%", func(v):
		opacity = v
		ApplyLayout()
		SaveCfg())
	AddToggle(c, "Unlock Mouse", unlock_mouse, func(on):
		unlock_mouse = on
		if IsOpen():
			if on and not mouse_taken:
				prev_mouse = Input.mouse_mode
				mouse_taken = true
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			elif not on and mouse_taken:
				Input.mouse_mode = prev_mouse
				mouse_taken = false
		SaveCfg())
	var names = []
	for k in KEYS:
		names.append(k[0])
	AddOption(c, "Menu Key", names, key_idx, func(i):
		key_idx = i
		SaveCfg())
	c = Card(st, "Shell Text")
	AddSlider(c, "Text Size", 12, 60, hud_size, "", func(v):
		hud_size = v
		ApplyLayout()
		SaveCfg())
	AddToggle(c, "Show At Bottom", hud_bottom, func(on):
		hud_bottom = on
		ApplyLayout()
		SaveCfg())
	c = Card(st, "Theme")
	var tn = []
	for t in THEMES:
		tn.append(t[0])
	AddOption(c, "Menu Theme", tn, theme_idx, func(i):
		theme_idx = i
		ApplyTheme()
		SaveCfg())
	c = Card(st, "Quality")
	AddOption(c, "HD Render", ["While Menu Open", "Always", "Off"], render_mode, func(i):
		render_mode = i
		ApplyRender()
		SaveCfg())
	c = Card(st, "Configs")
	AddButton(c, "Save Config", func(): SaveFeatures())
	AddButton(c, "Load Config", func(): LoadFeatures())
	c = Card(st, "Config")
	AddButton(c, "Reset Position", func():
		panel.position = Vector2(20, 20)
		ApplyLayout()
		SaveCfg())
	AddButton(c, "Reset Settings", func():
		ui_scale = 100.0
		opacity = 100.0
		hud_size = 22.0
		hud_bottom = false
		panel.position = Vector2(20, 20)
		ApplyLayout()
		SaveCfg())
