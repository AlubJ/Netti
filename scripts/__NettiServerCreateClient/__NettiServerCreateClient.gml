// Feather disable all

/// @ignore
function __NettiServerCreateClient(_socketID)
{
	var _client = { 
		socketID: _socketID,
		clientID: NettiGenerateClientID(10),
		clientPing: undefined,
		clientData: {  },
	};
	
	return _client;
}