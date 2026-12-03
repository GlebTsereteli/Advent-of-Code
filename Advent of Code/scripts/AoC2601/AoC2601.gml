
function AoC2601(_filename) {
	var _input = InputArrayReal(_filename);
	
	var _maxId = script_execute_ext(max, _input);
	counts = array_create(_maxId + 1);
	array_foreach(_input, function(_id) {
		counts[_id]++;
	});
	ids = array_unique(_input);
}
function AoC2601A() {
	return AoC2601Solve(-1);
}
function AoC2601B() {
	return AoC2601Solve(+1);
}

function AoC2601Solve(_dir) {
	dir = _dir;
	
	array_sort(ids, function(_a, _b) {
		return ((counts[_a] - counts[_b]) * dir);
	});
	
	return (ids[0] * ids[1] * ids[2]);
}
