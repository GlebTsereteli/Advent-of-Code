
function AoC2026Day02(_filename) {
	colors = InputArrayString(_filename);
	map = "roygbv";
	mapN = string_length(map);
	
	var _a = AoCPart(AoC2026Day02A);
	return {
		a: _a,
		b: AoCPart(AoC2026Day02B),
	};
}

function AoC2026Day02A() {
	return array_reduce(colors, function(_dist, _color) {
		var _target = string_pos(_color, map) - 1;
		return (_dist + mapN - Mod2(_dist - _target, mapN));
	}, 0);
}

function AoC2026Day02B() {
	array_sort(colors, function(_a, _b) {
		return (Mod2(1 - string_pos(_a, map), mapN) - Mod2(1 - string_pos(_b, map), mapN));
	});
	return AoC2026Day02A();
}
