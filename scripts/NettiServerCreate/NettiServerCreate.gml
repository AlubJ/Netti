// Feather disable all
///
///	Create a new networking server for use with Netti.
///
/// @param {Constant.SocketType} type The type of server to create.
/// @param {Real} port The port to create the server on. Use a port between 1-65535.
/// @param {Real} maxClients The maximum number of clients that are allowed to connect to the server.
///
/// @returns {Bool}

function NettiServerCreate(_type, _port, _maxClients)
{
	// Error handling
	if (__NettiSystem().__processIsClient)
	{
		__NettiError("Cannot create server whilst a client already exists. Destroy the client before starting a new server.");
	}
	
	if (__NettiSystem().__processIsServer)
	{
		__NettiError("Cannot create server whilst another server already exists. Destroy the server before starting a new one.");
	}
	
	if (_type == network_socket_wss)
	{
		__NettiError("`network_socket_wss` is not supported when creating a server. Use `network_socket_ws` instead.");
	}
	else if (_type == network_socket_udp)
	{
		__NettiError("`network_socket_udp` is not supported when creating a server. Use `network_socket_tcp` instead.");
	}
	
	if (_port < 1 or _port > 65535)
	{
		__NettiError("Cannot create a server on port " + string(_port) + ". Use a port within 1-65535");
	}
	
	// Server creation
	__NettiSystem().__server.__serverID = network_create_server_raw(_type, _port, _maxClients);
	
	if (__NettiSystem().__server.__serverID < 0)
	{
		__NettiError("Server creation failed.");
	}
	
	__NettiSystem().__server.__type = _type;
	__NettiSystem().__server.__port = _port;
	__NettiSystem().__server.__maxClients = _maxClients;
	__NettiSystem().__serverID = irandom(4_294_967_295);
	
	__NettiSystem().__processIsServer = true;
	
	time_source_start(__NettiSystem().__ping);
	
	__NettiTrace("Server created on port " + string(_port) + " with max clients of " + string(_maxClients));
	
	return true;
}