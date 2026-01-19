// Feather disable all

/// @ignore
function __NettiHandlerServerPingRelay(_buffer)
{
	// Get server time
	var _clientID = buffer_read(_buffer, buffer_string);
	var _serverTime = buffer_read(_buffer, buffer_f64);
	
	var _socket = __NettiClientGetFromID(_clientID)[$ "socketID"];
	
	// Relay the server time back to the server
	__NettiServerSendPingResponse(_socket, _serverTime);
}