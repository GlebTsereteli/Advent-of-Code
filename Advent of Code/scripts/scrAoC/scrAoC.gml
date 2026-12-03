
function AoC(_year = current_year, _day = current_day, _sample = false) {
	var _dayString = string_replace_all(string_format(_day, 2, 0), " ", "0");
	var _name = $"AoC{_year mod 100}{_dayString}";
	
	var _setup = AoCGetFunc(_name);
	var _funcA = AoCGetFunc($"{_name}A");
	var _funcB = AoCGetFunc($"{_name}B");
	
	var _setupTime = 0;
	var _a = undefined;
	var _b = undefined;
	var _totalTime = 0;
	with ({}) {
		var _filename = $"{_year}/{_dayString} {_sample ? "Sample" : "Input"}.txt";
		BENCH_START; BENCH_START;
		_setup(_filename);
		_setupTime = BENCH_END;
		_a = AoCPart(_funcA);
		_b = AoCPart(_funcB);
		_totalTime = BENCH_END;
	}
	
	var _compiler = code_is_compiled() ? "YYC" : "VM";
	var _message = $"| AoC {_year} Day {_dayString}{_sample ? " (sample)" : ""} | {_compiler} | Setup: {_setupTime} ms | A: {_a.value} ({_a.time} ms) | B: {_b.value} ({_b.time} ms) | Total: {_totalTime} ms";
	var _sep = $"+{string_repeat("-", string_length(_message))}+";
	Log($"\n{_sep}\n{_message} |\n{_sep}\n");
}
function AoCPart(_func) {
	BENCH_START;
	var _value = _func();
	var _time = BENCH_END;
	
	return {
		value: _value,
		time: _time,
	};
}
function AoCGetFunc(_name) {
	var _func = asset_get_index(_name);
	if (not script_exists(_func)) {
		Error($"AoCGetFunc(): missing function {_name}");
	}
	return _func;
}
