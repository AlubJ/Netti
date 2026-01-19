// Feather disable all

/// @ignore
function __NettiClientSendPing()
{
	// Get client list
	var _server = __NettiSystem().__client.__socket;
	
	var _buffer = buffer_create(1, buffer_grow, 1);
	
	NettiDataWriteBegin(_buffer, _NETTI_TYPE.PING_CLIENT, false);
	
	buffer_write(_buffer, buffer_string, __NettiSystem().__client.__clientID);
	buffer_write(_buffer, buffer_f64, current_time);
	
	NettiDataWriteEnd(_buffer);
	
	NettiDataSend(_server, _buffer);
	
	buffer_delete(_buffer);
}