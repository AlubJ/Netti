// Feather disable all

/// @ignore
function __NettiHandlerServerPing(_buffer)
{
	// Get server time
	var _clientID = buffer_read(_buffer, buffer_string);
	var _serverTime = buffer_read(_buffer, buffer_f64);
	
	// Get client
	var _client = __NettiClientGetFromID(_clientID);
	_client[$ "clientPing"] = current_time - _serverTime;
}