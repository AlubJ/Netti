// Feather disable all

/// @ignore
function __NettiStructPropagate(_sourceStruct, _destStruct)
{
	var _structNames = variable_struct_get_names(_sourceStruct);
	
	var _i = 0;
	repeat (array_length(_structNames))
	{
		_destStruct[$ _structNames[_i]] = _sourceStruct[$ _structNames[_i]];
		_i++;
	}
}