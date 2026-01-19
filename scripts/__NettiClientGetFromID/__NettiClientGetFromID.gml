// Feather disable all

/// @ignore
function __NettiClientGetFromID(_clientID)
{
	var _clients = __NettiSystem().__clients;
	var _clientNames = variable_struct_get_names(_clients);
	var _client = -1;
	
	var _i = 0;
	repeat(array_length(_clientNames))
	{
		if (_clients[$ _clientNames[_i]].clientID == _clientID)
		{
			_client = _clients[$ _clientNames[_i]];
		}
		++_i;
	}
	
	return _client;
}