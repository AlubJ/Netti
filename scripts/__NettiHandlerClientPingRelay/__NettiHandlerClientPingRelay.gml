// Feather disable all

/// @ignore
function __NettiHandlerClientPingRelay(_buffer)
{
	// Get server time
	var _serverTime = buffer_read(_buffer, buffer_f64);
	
	// Relay the server time back to the server
	__NettiClientSendPingResponse(__NettiSystem().__client.__socket, _serverTime);
}