
function AoC(_year = current_year, _day = current_day, _sample = false) {
	var _dayString = string_replace_all(string_format(_day, 2, 0), " ", "0");
	var _name = $"AoC{_year}Day{_dayString}";
	
	var _dispatcher = asset_get_index(_name);
	if (not script_exists(_dispatcher)) {
		Error($"AoC(): missing function {_name}");
	}
	
	var _result = undefined;
	var _total = 0;
	with ({}) {
		var _filename = $"{_year}/{_dayString} {_sample ? "Sample" : "Input"}.txt";
		BENCH_START;
		_result = _dispatcher(_filename);
		_total = BENCH_END;
	}
	
	var _a = _result.a;
	var _b = _result.b;
	var _setup = _total - _a.time - _b.time;
	var _compiler = code_is_compiled() ? "YYC" : "VM";
	var _message = $"| AoC {_year} Day {_dayString}{_sample ? " (sample)" : ""} | {_compiler} | Setup: {_setup} ms | A: {_a.value} ({_a.time} ms) | B: {_b.value} ({_b.time} ms) | Total: {_total} ms";
	var _sep = $"+{string_repeat("-", string_length(_message))}+";
	Log($"\n{_sep}\n{_message} |\n{_sep}\n");
}
function AoCPart(_func, _input = undefined, _data = undefined) {
	BENCH_START;
	var _value = _func(_input, _data);
	var _time = BENCH_END;
	
	return {
		value: _value,
		time: _time,
	};
}
