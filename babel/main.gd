extends Node
## Defilade Babel: adds community languages to the game's own language list (OPTIONS).
## Every file in babel/languages is one language. The game itself applies and saves the choice.
## It uses no network and does not change the game's files.

const LANGUAGE := "res://scripts/ui/language.gd"
const COACH := "res://scripts/fx/coach_voice.gd"
## Languages shown at a time in the options page. With more, arrows turn the page.
const PER_PAGE := 3

var _dir := ""
var _cfg := ConfigFile.new()
var _languages: Array[Dictionary] = []
var _active := false
var _coach: Node
var _coach_en := {}


func _init() -> void:
	_dir = OS.get_executable_path().get_base_dir().path_join("babel")
	_cfg.load(_dir.path_join("settings.cfg"))
	if _on("enabled", true):
		_active = _install()


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if not _active:
		return
	if _on("audit", false):
		(load(LANGUAGE) as GDScript).set("audit", true)
	get_tree().node_added.connect(_on_node)


func _on(key: String, fallback: bool) -> bool:
	return bool(_cfg.get_value("babel", key, fallback))


## Prepares, on this PC, a pack with the new languages and mounts it in memory.
## It starts from the scripts the game already has, and only adapts the ones it knows.
func _install() -> bool:
	var patches: Variant = JSON.parse_string(FileAccess.get_file_as_string(_dir.path_join("patches.json")))
	if not patches is Dictionary:
		print("[babel] patches.json is missing: the game stays as it is")
		return false
	var list: Dictionary = patches["language"]
	if FileAccess.get_sha256(list["path"]) != String(list["sha256"]):
		print("[babel] the game was updated: a new version of the mod is needed")
		return false
	var key := _game_version() + FileAccess.get_sha256(_dir.path_join("patches.json")) + FileAccess.get_sha256(_dir.path_join("sources.json"))
	key += _read_languages()
	if _languages.is_empty():
		print("[babel] no languages found")
		return false

	var recipes := {list["path"]: _list_recipe(list)}
	var changed := 0
	if _on("overlay", true):
		for path: String in patches["overlay"]:
			if FileAccess.get_sha256(path) == String(patches["overlay"][path]["sha256"]):
				recipes[path] = patches["overlay"][path]
			else:
				changed += 1
	if changed > 0:
		print("[babel] the game changed %d scripts: some labels will stay in English" % changed)

	key = (key + "|".join(recipes.keys())).md5_text()
	for folder: String in [_dir.path_join("generated"), OS.get_user_data_dir().path_join("babel")]:
		var pack := folder.path_join(key + ".zip")
		if FileAccess.file_exists(pack) or _build(folder, pack, recipes):
			var ok := ProjectSettings.load_resource_pack(pack, true)
			print("[babel] %d languages, %d scripts adapted: %s" % [_languages.size(), recipes.size(), ok])
			return ok
	print("[babel] could not prepare the languages: the game stays as it is")
	return false


## Loads every usable file in babel/languages and returns a key that changes with them.
func _read_languages() -> String:
	var key := ""
	var seen := ["en", "zh_CN"]
	var names := DirAccess.get_files_at(_dir.path_join("languages"))
	names.sort()
	for file in names:
		if file.get_extension() != "json":
			continue
		var text := FileAccess.get_file_as_string(_dir.path_join("languages").path_join(file))
		var data: Variant = JSON.parse_string(text)
		if not data is Dictionary or not data.get("texts") is Dictionary or not data.get("name") is String \
				or not String(data.get("id", "")).is_valid_ascii_identifier() or data["id"] in seen:
			print("[babel] %s is not a usable language file" % file)
			continue
		seen.append(data["id"])
		_languages.append(data)
		key += text.sha256_text()
	# "order" puts a language ahead of the others; the rest go by file name.
	_languages.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return [float(a.get("order", 100)), a["id"]] < [float(b.get("order", 100)), b["id"]])
	return key


## The recipe that adds one entry per language to the game's own list.
func _list_recipe(list: Dictionary) -> Dictionary:
	var t: Dictionary = list["tokens"]
	var texts := []
	var pieces := []
	for language in _languages:
		var entry := {"id": language["id"], "name": language["name"], "file": _path(language)}
		if language.has("font"):
			entry["font"] = language["font"]
		pieces.append(t["{"])
		for field: String in entry:
			pieces.append_array([[3, field], t[":"], [3, entry[field]], t[","]])
			texts.append_array([field, entry[field]])
		pieces.append_array([t["}"], t[","]])
	return {"ids": [], "texts": texts, "changes": [[list["at"], 1, pieces]]}


func _path(language: Dictionary) -> String:
	return "res://Assets/lang/babel_%s.json" % language["id"]


## Changes with every game update, so the lines are looked up again.
func _game_version() -> String:
	var pack := OS.get_executable_path().get_basename() + ".pck"
	return "%d-%d" % [FileAccess.get_modified_time(pack), FileAccess.get_size(pack)]


func _build(folder: String, pack: String, recipes: Dictionary) -> bool:
	if DirAccess.make_dir_recursive_absolute(folder) != OK:
		return false
	for old in DirAccess.get_files_at(folder):
		if old.get_extension() in ["zip", "tmp"]:
			DirAccess.remove_absolute(folder.path_join(old))
	var sources: Variant = JSON.parse_string(FileAccess.get_file_as_string(_dir.path_join("sources.json")))
	if not sources is Dictionary:
		return false
	var patcher: GDScript = load(_dir.path_join("patcher.gd"))
	var finder: RefCounted = (load(_dir.path_join("finder.gd")) as GDScript).new(patcher)
	finder.call("scan", sources, _languages)
	var files := {}
	for language in _languages:
		var doc := {"locale": language["id"], "messages": finder.call("messages", language)}
		files[_path(language).trim_prefix("res://")] = JSON.stringify(doc, "", false).to_utf8_buffer()
	for path: String in recipes:
		var made: PackedByteArray = patcher.call("patch", FileAccess.get_file_as_bytes(path), recipes[path])
		if made.is_empty():
			print("[babel] could not adapt %s" % path)
			return false
		files[path.trim_prefix("res://")] = made
	var zip := ZIPPacker.new()
	var draft := pack + ".tmp"
	if zip.open(draft) != OK:
		return false
	for name: String in files:
		if zip.start_file(name) != OK or zip.write_file(files[name]) != OK or zip.close_file() != OK:
			zip.close()
			return false
	return zip.close() == OK and DirAccess.rename_absolute(draft, pack) == OK


## True while the game shows one of the languages this mod adds.
func _ours() -> bool:
	var current := String((load(LANGUAGE) as GDScript).get("current"))
	return _languages.any(func(l: Dictionary) -> bool: return l["id"] == current)


func _exit_tree() -> void:
	if not _active:
		return
	var language: GDScript = load(LANGUAGE)
	if language != null and language.get("_tr") != null and _ours():
		TranslationServer.remove_translation(language.get("_tr"))


## The game tells every node when the player changes the language.
func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_instance_valid(_coach):
		_teach.call_deferred()


func _on_node(node: Node) -> void:
	if node is Button and node.has_meta("lang"):
		if node.get_meta("lang") == "en":
			_page_names.call_deferred(node)
		return
	var script: Script = node.get_script()
	if script == null or script.resource_path != COACH:
		return
	node.call("_load")
	_coach = node
	_coach_en = (node.get("_baked") as Dictionary).duplicate()
	_teach()


## With many languages their names no longer fit: shows them in pages, with an arrow on each side.
func _page_names(first: Button) -> void:
	if not is_instance_valid(first) or not first.get_parent() is HBoxContainer:
		return
	var row: HBoxContainer = first.get_parent()
	var names := row.get_children().filter(func(n: Node) -> bool: return n.has_meta("lang"))
	if names.size() <= PER_PAGE or row.has_meta("babel"):
		return
	var line := HBoxContainer.new()
	# Moving a name announces it again as a new node: this line is already done.
	line.set_meta("babel", true)
	line.alignment = BoxContainer.ALIGNMENT_CENTER
	line.add_theme_constant_override("separation", row.get_theme_constant("separation"))
	# As wide as the widest page, so the arrows stay still.
	var gap := row.get_theme_constant("separation")
	for start in range(0, names.size(), PER_PAGE):
		var width := -gap
		for name: Button in names.slice(start, start + PER_PAGE):
			width += int(name.get_combined_minimum_size().x) + gap
		line.custom_minimum_size.x = maxf(line.custom_minimum_size.x, width)
	row.add_child(_arrow(first, "\u2039", names, -1))
	row.add_child(line)
	row.add_child(_arrow(first, "\u203a", names, 1))
	var current := String((load(LANGUAGE) as GDScript).get("current"))
	var page := 0
	for i in names.size():
		names[i].reparent(line, false)
		if names[i].get_meta("lang") == current:
			page = i / PER_PAGE
	_show_page(names, page)


func _show_page(names: Array, page: int) -> void:
	for i in names.size():
		names[i].visible = i / PER_PAGE == page


func _arrow(like: Button, sign_text: String, names: Array, way: int) -> Button:
	var b := Button.new()
	b.text = sign_text
	b.flat = true
	b.focus_mode = like.focus_mode
	b.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
	b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	b.add_theme_font_override("font", like.get_theme_font("font"))
	b.add_theme_font_size_override("font_size", like.get_theme_font_size("font_size"))
	b.pressed.connect(func() -> void:
		var pages := ceili(names.size() / float(PER_PAGE))
		for i in names.size():
			if names[i].visible:
				_show_page(names, posmod(i / PER_PAGE + way, pages))
				return)
	return b


## The tutorial instructor shows its lines word by word, in time with the voice.
## This swaps those words for the translated line, spread over the same audio.
func _teach() -> void:
	if not is_instance_valid(_coach):
		return
	var baked: Dictionary = _coach.get("_baked")
	baked.clear()
	baked.merge(_coach_en)
	if not _ours():
		return
	var lines_script: GDScript = (_coach.get_script() as Script).get_script_constant_map().get("LINES")
	if lines_script == null:
		return
	var texts: Dictionary = (load("res://scripts/ui/dossier.gd") as GDScript).get("lang")
	var lines: Dictionary = lines_script.get_script_constant_map().get("LINES", {})
	var tail := float(lines_script.get_script_constant_map().get("TAIL", 0.0))
	var done := 0
	for id: String in lines:
		var line := String(texts.get(lines[id], ""))
		if line.is_empty():
			continue
		var had: Dictionary = baked.get(id, {})
		var old: Array = had.get("words", [])
		if old.is_empty():
			var e: Dictionary = lines_script.call("reading", lines_script.call("placeholder_text", line))
			had = {"words": e["words"], "duration": float(e["duration"]) - tail, "file": ""}
		else:
			had = had.duplicate(true)
			had["words"] = _retime(old, line)
		baked[id] = had
		done += 1
	print("[babel] instructor: %d of %d lines" % [done, lines.size()])


## Spreads the line over the timing of the original words, by progress in letters.
func _retime(old: Array, line: String) -> Array:
	var total := 0
	for w: Dictionary in old:
		total += String(w.get("w", "")).length()
	var words := line.split(" ", false)
	var letters := 0
	for w in words:
		letters += w.length()
	var starts := PackedFloat64Array()
	var at := 0
	for w in words:
		var goal := float(at) / maxf(letters, 1) * total
		var seen := 0.0
		var t := 0.0
		for o: Dictionary in old:
			var n := float(String(o.get("w", "")).length())
			t = float(o.get("t", 0.0))
			if goal <= seen + n:
				t += float(o.get("d", 0.2)) * clampf((goal - seen) / maxf(n, 1.0), 0.0, 1.0)
				break
			seen += n
		starts.append(t)
		at += w.length()
	var last: Dictionary = old.back()
	var end := float(last.get("t", 0.0)) + float(last.get("d", 0.2))
	var out := []
	for i in words.size():
		var next := starts[i + 1] if i + 1 < words.size() else end
		out.append({"w": words[i], "t": starts[i], "d": clampf(next - starts[i], 0.05, 0.6)})
	return out
