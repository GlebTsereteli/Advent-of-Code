
function AoC2603(_filename) {
	var _lines = InputLines(_filename);
	h = array_length(_lines);
	w = string_length(_lines[0]);
	
	var _treeByte = ord("#");
	grid = array_create(h);
	for (var _r = 0; _r < h; _r++) {
		var _line = _lines[_r];
		var _row = array_create(w);
		for (var _c = 0; _c < w; _c++) {
			_row[_c] = (string_byte_at(_line, _c + 1) == _treeByte);
		}
		grid[_r] = _row;
	}
}
function AoC2603A() {
	var _n = 0;
	
	for (var _r = 0; _r < h; _r++) {
		for (var _c = 0; _c < w; _c++) {
			if (not grid[_r][_c]) continue;
			
			for (var _d = 1; (_r + _d < h) and (_c + _d < w); _d++) {
				_n += grid[_r][_c + _d] and grid[_r + _d][_c] and grid[_r + _d][_c + _d];
			}
		}
	}
	
	return _n;
}
function AoC2603B() {
	
}

//Log("");
//for (var _r = 0; _r < h; _r++) {
//	var _row = "";
//	for (var _c = 0; _c < w; _c++) {
//		var _char = grid[_r][_c];
//		_row += _char ? "#" : ".";
//	}
//	Log($"{_row}");
//}
