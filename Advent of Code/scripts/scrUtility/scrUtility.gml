
// Benchmarking
global.benchStack = [];
#macro BENCH_START array_push(global.benchStack, get_timer())
#macro BENCH_END ((get_timer() - array_pop(global.benchStack)) / 1000)

// Input
function InputString(_filename) {
	if (not file_exists(_filename)) {
		Error($"InputString(): missing file {_filename}");
	}
	
	var _buffer = buffer_load(_filename);
	var _string = buffer_read(_buffer, buffer_text);
	buffer_delete(_buffer);
	return _string;
}
function InputArrayString(_filename) {
	var _string = InputString(_filename);
	return array_map(string_split(string_replace_all(_string, "\r", ""), "\n", true), function(_string) {
		return string_trim(_string);
	});
}
function InputArrayReal(_filename) {
	var _string = InputString(_filename);
	return array_map(string_split(string_replace_all(_string, "\r", ""), "\n", true), function(_string) {
		return real(string_trim(_string));
	});
}

// Coms
function Log(_message) {
	show_debug_message(_message);
}
function Shout(_message) {
	var _div = $"\n{string_repeat("=", 100)}\n";
	show_message($"\n{_div}{_message}.{_div}\n\n");
}
function Error(_message) {
	var _div = $"\n{string_repeat("=", 100)}\n";
	show_error($"\n{_div}{_message}.{_div}\n\n", true);
}

// Data structures
function DSMap() {
	static _map = ds_map_create();
	ds_map_clear(_map);
	return _map;
}
