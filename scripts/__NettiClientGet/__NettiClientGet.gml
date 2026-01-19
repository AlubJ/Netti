// Feather disable all

/// @ignore
function __NettiClientGet(_socketID)
{
	var _clients = __NettiSystem().__clients;
	if (variable_struct_exists(_clients, _socketID))
	{
		return _clients[$ _socketID];
	}
	
	return -1; 
}