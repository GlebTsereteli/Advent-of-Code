
function AoC2026Day02(_filename) {
	colors = InputArrayString(_filename);
	map = "roygbv";
	mapN = string_length(map);
}
function AoC2026Day02A() {
	return array_reduce(colors, function(_dist, _color) {
		var _target = string_pos(_color, map) - 1;
		return (_dist + mapN - Mod2(_dist - _target, mapN));
	}, 0);
}
function AoC2026Day02B() {
	var _n = array_length(colors);
	for (var _back = mapN - 1; _back > 0; _back--) {
		var _char = string_char_at(map, mapN - _back + 1);
		if (array_contains(colors, _char)) {
			return (_n * mapN - _back);
		}
	}
	return (_n * mapN);
}
