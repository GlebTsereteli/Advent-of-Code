
function AoC2603(_filename) {
	var _lines = InputLines(_filename);
	h = array_length(_lines);
	w = string_length(_lines[0]);
	
	grid = array_create(h);
	rows = [];
	cols = [];
	
	var _treeByte = ord("#");
	for (var _r = 0; _r < h; _r++) {
		var _line = _lines[_r];
		var _row = array_create(w);
		for (var _c = 0; _c < w; _c++) {
			var _tree = (string_byte_at(_line, _c + 1) == _treeByte);
			_row[_c] = _tree;
			if (_tree) {
				array_push(rows, _r);
				array_push(cols, _c);
			}
		}
		grid[_r] = _row;
	}
}
function AoC2603A() {
	return AoC2603Solve(false);
}
function AoC2603B() {
	return AoC2603Solve(true);
}

function AoC2603Solve(_rotated) {
	var _count = array_length(rows);
	var _n = 0;
	
	for (var _i = 0; _i < _count; _i++) {
		var _r1 = rows[_i];
		var _c1 = cols[_i];
		for (var _j = _i + 1; _j < _count; _j++) {
			var _r2 = rows[_j];
			var _c2 = cols[_j];
			var _dr = _r2 - _r1;
			var _dc = _c2 - _c1;
			if (not _rotated and (_dr > 0)) break;
			if (_dc <= 0) continue;
			
			var _r3 = _r2 + _dc;
			var _c3 = _c2 - _dr;
			var _r4 = _r1 + _dc;
			var _c4 = _c1 - _dr;
			if ((_c4 < 0) or (_r3 >= h)) continue;
			
			_n += grid[_r3][_c3] and grid[_r4][_c4];
		}
	}
	
	return _n;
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
