// Feather disable all

/// @ignore
function __NettiServerAddClient(_client)
{
	if (variable_struct_exists(__NettiSystem().__clients, _client.socketID))
	{
		__NettiError("Client is already connected.");
	}
	
	__NettiSystem().__clients[$ _client.socketID] = _client;
}