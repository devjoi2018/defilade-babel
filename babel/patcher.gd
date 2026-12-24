extends RefCounted
## Applies the recipes in patches.json to the compiled scripts (.gdc) the player already has.
## Each recipe adds pieces at exact positions; no game script ships with the mod.

const HEADER := 12
const IDENTIFIER := 2
const LITERAL := 3


## Returns the changed script, or an empty array if anything does not add up.
static func patch(raw: PackedByteArray, recipe: Dictionary) -> PackedByteArray:
	var none := PackedByteArray()
	if raw.size() < HEADER or raw.slice(0, 4).get_string_from_ascii() != "GDSC" or raw.decode_u32(8) == 0:
		return none
	var b := raw.slice(HEADER).decompress(raw.decode_u32(8), FileAccess.COMPRESSION_ZSTD)
	if b.size() < 16:
		return none
	var id_count := b.decode_u32(0)
	var const_count := b.decode_u32(4)
	var line_count := b.decode_u32(8)
	var token_count := b.decode_u32(12)

	var at := 16
	var ids := {}
	for i in id_count:
		var n := 4 + 4 * b.decode_u32(at)
		ids[b.slice(at, at + n)] = i
		at += n
	var id_bytes := b.slice(16, at)
	var id_index := {}
	for word: String in recipe["ids"]:
		var coded := _identifier(word)
		if not ids.has(coded):
			ids[coded] = ids.size()
			id_bytes.append_array(coded)
		id_index[word] = ids[coded]

	var const_start := at
	var texts := {}
	for i in const_count:
		var end := skip(b, at)
		if end < 0:
			return none
		if b.decode_u32(at) == TYPE_STRING:
			texts[b.slice(at, end)] = i
		at = end
	var const_bytes := b.slice(const_start, at)
	var text_index := {}
	for word: String in recipe["texts"]:
		var coded := _text(word)
		if not texts.has(coded):
			texts[coded] = const_count
			const_count += 1
			const_bytes.append_array(coded)
		text_index[word] = texts[coded]

	var maps := b.slice(at, at + 16 * line_count)
	at += 16 * line_count
	var starts := PackedInt32Array()
	for i in token_count:
		starts.append(at)
		at += 8 if b[at] & 0x80 else 5
	if at != b.size():
		return none
	starts.append(at)

	# Each change: [position, 1 = belongs to what precedes / 0 = to what follows, pieces]
	var out := PackedByteArray()
	var moved := {}
	var total := token_count
	var copied := 0
	for change: Array in recipe["changes"]:
		var i := int(change[0])
		out.append_array(b.slice(starts[copied], starts[i]))
		copied = i
		var before := int(change[1]) == 1
		var owner := i - 1 if before else i
		var line := b.slice(starts[owner + 1] - 4, starts[owner + 1])
		for piece: Variant in change[2]:
			if piece is Array:
				var kind := int(piece[0])
				var index: int = id_index[piece[1]] if kind == IDENTIFIER else text_index[piece[1]]
				var head := PackedByteArray([0, 0, 0, 0])
				head.encode_u32(0, index << 8 | 0x80 | kind)
				out.append_array(head)
			else:
				out.append(int(piece))
			out.append_array(line)
		var many: int = (change[2] as Array).size()
		total += many
		var had: Array = moved.get(i, [0, 0])
		had[0 if before else 1] += many
		moved[i] = had
	out.append_array(b.slice(starts[copied], starts[token_count]))

	# The line index points at positions: shift it by whatever was added before.
	for m in 2 * line_count:
		var token := maps.decode_u32(8 * m)
		var shift := 0
		for i: int in moved:
			if i < token:
				shift += moved[i][0] + moved[i][1]
			elif i == token:
				shift += moved[i][0]
		maps.encode_u32(8 * m, token + shift)

	var body := PackedByteArray()
	body.resize(16)
	body.encode_u32(0, ids.size())
	body.encode_u32(4, const_count)
	body.encode_u32(8, line_count)
	body.encode_u32(12, total)
	body.append_array(id_bytes)
	body.append_array(const_bytes)
	body.append_array(maps)
	body.append_array(out)
	var result := raw.slice(0, HEADER)
	result.encode_u32(8, body.size())
	result.append_array(body.compress(FileAccess.COMPRESSION_ZSTD))
	return result


static func _identifier(word: String) -> PackedByteArray:
	var chars := word.to_utf32_buffer()
	for i in chars.size():
		chars[i] ^= 0xb6
	var out := PackedByteArray([0, 0, 0, 0])
	out.encode_u32(0, word.length())
	out.append_array(chars)
	return out


static func _text(word: String) -> PackedByteArray:
	var chars := word.to_utf8_buffer()
	var out := PackedByteArray()
	out.resize(8)
	out.encode_u32(0, TYPE_STRING)
	out.encode_u32(4, chars.size())
	out.append_array(chars)
	while out.size() % 4:
		out.append(0)
	return out


## Position right after the constant that starts at `at`, or -1 for an unknown type.
static func skip(b: PackedByteArray, at: int) -> int:
	var head := b.decode_u32(at)
	var wide := 8 if head >> 16 & 1 else 4
	at += 4
	match head & 0xff:
		TYPE_NIL:
			return at
		TYPE_BOOL:
			return at + 4
		TYPE_INT, TYPE_FLOAT:
			return at + wide
		TYPE_STRING, TYPE_STRING_NAME:
			return _skip_text(b, at)
		TYPE_NODE_PATH:
			var parts := (b.decode_u32(at) & 0x7fffffff) + b.decode_u32(at + 4)
			at += 12
			for i in parts:
				at = _skip_text(b, at)
			return at
	return -1


static func _skip_text(b: PackedByteArray, at: int) -> int:
	return at + 4 + (b.decode_u32(at) + 3 & ~3)
