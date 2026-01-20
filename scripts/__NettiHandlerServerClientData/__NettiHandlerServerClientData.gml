// Feather disable all

/// @ignore
function __NettiHandlerServerClientData(_buffer)
{
	// Deserialize buffer
	var _struct = NIFReadBuffer(_buffer);
	
	// Get client
	var _client = NettiClientsGetClientByID(_struct[$ "clientID"]);
	
	// Propagate
	__NettiStructPropagate(_struct, _client.clientData);
	
	// Remove the clientID
	variable_struct_remove(_client.clientData, "clientID");
	
	// Broadcast to all other clients
	NettiServerBroadcast(_struct, _NETTI_TYPE.CLIENT_DATA, true);
}