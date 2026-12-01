
function AoC2026Day01(_filename) {
	var _input = InputArrayReal(_filename);
	return {
		a: AoCPart(AoC2026Day01A, _input),
		b: AoCPart(AoC2026Day01B, _input),
	};
}
function AoC2026Day01A(_input) {
	return AoC2026Day01Solve(_input, -1);
}
function AoC2026Day01B(_input) {
	return AoC2026Day01Solve(_input, 1);
}

function AoC2026Day01Solve(_input, _dir) {
	input = _input;
	dir = _dir;
	
	var _maxId = script_execute_ext(max, input);
	counts = array_create(_maxId + 1, 0);
	array_foreach(input, function(_id) {
		counts[_id]++;
	});
	
	ids = array_unique(input);
	array_sort(ids, function(_a, _b) {
		return (sign(counts[_a] - counts[_b]) * dir);
	});
	
	return (ids[0] * ids[1] * ids[2]);
}
