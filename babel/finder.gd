extends RefCounted
## Finds the original English line of every translation inside the player's own copy of the game.
## The language files only carry a fingerprint of the English, never the text itself.

## English helper words the game slips into a sentence ("%d of our men %s taken"). The translations do without them.
const HELPERS := ["is", "are", "was", "were", "its", "their"]
## Two loose words in a row cannot be told apart, so these lines get one version per verb.
const PAIR := ": %s %s."
const PAIR_VERBS := ["dug", "laid"]
const KEEP := "%(?:%|[-+0#]*\\d*(?:\\.\\d+)?[sdifxXeEgGc])|\\{\\w+\\}|\\[[^\\]]*\\]"

var _patcher: GDScript
var _keep := RegEx.create_from_string(KEEP)
var _spaces := RegEx.create_from_string(" +")
var _composed := {}
var _want := {}
var _found := {}


func _init(patcher: GDScript) -> void:
	_patcher = patcher


## Reads the files listed in sources.json once, for all languages together.
func scan(sources: Dictionary, languages: Array) -> void:
	_composed = sources["composed"]
	for language: Dictionary in languages:
		for id: String in language["texts"]:
			_want[id] = true
	for id: String in _composed:
		for piece: String in _composed[id]:
			if piece.begins_with("#"):
				_want[piece.substr(1)] = true
	for path: String in sources["files"]:
		if path.ends_with(".json"):
			_walk(JSON.parse_string(FileAccess.get_file_as_string("res://" + path)))
		else:
			_script(FileAccess.get_file_as_bytes("res://" + path), path in sources["joined"])
	# Lines the game builds from several pieces.
	for id: String in _composed:
		var line := ""
		for piece: String in _composed[id]:
			if not piece.begins_with("#"):
				line += piece
			elif _found.has(piece.substr(1)):
				line += _found[piece.substr(1)]
			else:
				line = ""
				break
		if not line.is_empty():
			_found[id] = line


## The {English: translation} dictionary the game's own language system expects.
## The order matters: the game tries its templates in it.
func messages(language: Dictionary) -> Dictionary:
	var out := {}
	var texts: Dictionary = language["texts"]
	for id: String in texts:
		if _found.has(id):
			out[_found[id]] = texts[id]
	var lost := texts.size() - out.size()
	for key: String in out.keys():
		var own := key.find("}=") if key.begins_with("{") else -1
		var upper := key.substr(0, own + 2) + key.substr(own + 2).to_upper() if own > 0 else _upper(key)
		if not out.has(upper):
			var ours: String = out[key]
			if language["id"] == "tr":
				ours = _dotted(ours)
			out[upper] = ours.to_upper() if own > 0 else _upper(ours)
	for word: String in HELPERS:
		if not out.has(word):
			out[word] = ""
	for key: String in out.keys():
		if key.ends_with(PAIR):
			var ours := String(out[key])
			var at := ours.rfind("%s")
			for verb: String in PAIR_VERBS:
				out[key.trim_suffix(PAIR) + ": %s " + verb + "."] = ours.left(at) + ours.substr(at + 2)
	# Some lines start with a joint (" · MOVING", "\nNOBODY ON IT") that the game drops or draws apart.
	for key: String in out.keys():
		var bare := _bare(key)
		if bare != key and bare.length() > 2 and not out.has(bare):
			out[bare] = _bare(out[key])
	print("[babel] %s: %d lines found in the game, %d not found" % [language["id"], texts.size() - lost, lost])
	return out


func _bare(s: String) -> String:
	while s.left(1) in [" ", "·", "\n"] and not s.is_empty():
		s = s.substr(1)
	return s


func _check(s: String) -> void:
	var id := s.md5_text().left(16)
	if _want.has(id):
		_found[id] = s


## A text and the lines the game splits it into (wiki and patch notes).
func _parts(s: String) -> void:
	_check(s)
	if s.begins_with("[{\"version\""):
		var notes: Variant = JSON.parse_string(s)
		if notes is Array:
			for note: Dictionary in notes:
				_parts(note["text"])
	elif s.contains("\n"):
		for line in s.split("\n"):
			line = _spaces.sub(line.replace("`", "").strip_edges(), " ", true)
			_check(line.substr(2).strip_edges() if line.left(2) in ["- ", "* ", "• "] else line)


func _walk(value: Variant) -> void:
	if value is Dictionary:
		for key: Variant in value:
			_check(str(key))
			_walk(value[key])
	elif value is Array:
		for item: Variant in value:
			_walk(item)
	elif value is String:
		_check(value)


func _script(raw: PackedByteArray, joined: bool) -> void:
	if raw.size() < 12 or raw.decode_u32(8) == 0:
		return
	var b := raw.slice(12).decompress(raw.decode_u32(8), FileAccess.COMPRESSION_ZSTD)
	if b.size() < 16:
		return
	var at := 16
	for i in b.decode_u32(0):
		at += 4 + 4 * b.decode_u32(at)
	var texts := {}
	for i in b.decode_u32(4):
		var end: int = _patcher.call("skip", b, at)
		if end < 0:
			return
		if b.decode_u32(at) == TYPE_STRING:
			texts[i] = b.slice(at + 8, at + 8 + b.decode_u32(at + 4)).get_string_from_utf8()
			_parts(texts[i])
		at = end
	if not joined:
		return
	# Lines the game writes in several pieces: "one part " + "and the other".
	at += 16 * b.decode_u32(8)
	var plus := 22
	var run := ""
	var pieces := 0
	var after_plus := false
	for i in b.decode_u32(12):
		var wide := b[at] & 0x80 != 0
		var kind := b[at] & 0x7f
		var text: Variant = texts.get(b.decode_u32(at) >> 8) if wide and kind == 3 else null
		if text != null and (pieces == 0 or after_plus):
			run += text
			pieces += 1
			after_plus = false
		elif kind == plus and pieces > 0 and not after_plus:
			after_plus = true
		else:
			if pieces > 1:
				_parts(run)
			run = text if text != null else ""
			pieces = 1 if text != null else 0
			after_plus = false
		at += 8 if wide else 5


## Turkish has two letters i, and each has its own capital.
func _dotted(s: String) -> String:
	var out := ""
	var at := 0
	for mark in _keep.search_all(s):
		out += s.substr(at, mark.get_start() - at).replace("i", "İ") + mark.get_string()
		at = mark.get_end()
	return out + s.substr(at).replace("i", "İ")


## Upper case that leaves the marks alone (%s, {NAME}, [b]).
func _upper(s: String) -> String:
	var out := ""
	var at := 0
	for mark in _keep.search_all(s):
		out += s.substr(at, mark.get_start() - at).to_upper() + mark.get_string()
		at = mark.get_end()
	return out + s.substr(at).to_upper()
