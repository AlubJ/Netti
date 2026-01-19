// Feather disable all
///
///	Create a new client for use with Netti. This function will create and return a socket that you can use to connect to a server.
///
/// @param {Constant.SocketType} type The type of socket to create.
///
/// @returns {Undefined}

function NettiClientCreate(_type)
{
	// Error handling
	if (__NettiSystem().__processIsClient)
	{
		__NettiError("Cannot create client whilst another client already exists. Destroy the client before creating a new one.");
	}
	
	if (__NettiSystem().__processIsServer)
	{
		__NettiError("Cannot create client whilst a server already exists. Destroy the server before creating a new client.");
	}
	
	if (_type == network_socket_udp)
	{
		__NettiError("`network_socket_udp` is not supported when creating a client. Use `network_socket_tcp` instead.");
	}
	
	// Create socket
	__NettiSystem().__client.__socket = network_create_socket(_type);
	
	__NettiSystem().__client.__socketType = _type;
	__NettiSystem().__client.__status = _NETTI_STATUS.NOTCONNECTED;
	__NettiSystem().__processIsClient = true;
}