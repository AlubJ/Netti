// Feather disable all

/// @ignore
function __NettiHandlerServerClientData(_buffer)
{
	// Get server time
	var _struct = NIFReadBuffer(_buffer);
	
	// Get client
	var _client = NettiServerGetClientByID(_struct[$ "clientID"]);
	
	// Propagate
	__NettiStructPropagate(_struct, _client);
}