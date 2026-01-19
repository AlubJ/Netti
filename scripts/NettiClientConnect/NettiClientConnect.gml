// Feather disable all
///
///	Connect a client to a server.
///
/// @param {String} url The URL to connect to.
/// @param {Real} port The port to connect to. Use a port between 1-65535.
///
/// @returns {Undefined}

function NettiClientConnect(_url, _port)
{
	// Error handling
	if (!__NettiSystem().__processIsClient)
	{
		__NettiError("Cannot connect the client to a server before creating a new client.");
	}
	
	// Connect
	network_connect_raw_async(__NettiSystem().__client.__socket, _url, _port);
	
	__NettiSystem().__client.__connectionURL = _url;
	__NettiSystem().__client.__connectionPort = _port;
	__NettiSystem().__client.__status = _NETTI_STATUS.CONNECTING;
}