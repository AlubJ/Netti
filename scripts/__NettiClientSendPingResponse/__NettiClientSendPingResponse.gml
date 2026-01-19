// Feather disable all

/// @ignore
function __NettiClientSendPingResponse(_socketID, _serverTime)
{
	var _buffer = buffer_create(1, buffer_grow, 1);
	
	NettiDataWriteBegin(_buffer, _NETTI_TYPE.PING_SERVER, false);
	
	buffer_write(_buffer, buffer_string, __NettiSystem().__client.__clientID);
	buffer_write(_buffer, buffer_f64, _serverTime);
	
	NettiDataWriteEnd(_buffer);
	
	NettiDataSend(_socketID, _buffer);
	
	buffer_delete(_buffer);
}