// Feather disable all

/// @ignore
function __NettiHandlerClientClientData(_buffer)
{
	// Deserialize buffer
	var _struct = NIFReadBuffer(_buffer);
	
	// Get client
	var _client = NettiClientsGetClientByID(_struct[$ "clientID"]);
	
	// Propagate
	__NettiStructPropagate(_struct, _client.clientData);
	
	// Remove the clientID
	if (variable_struct_remove(_client.clientData, "clientID"));
}