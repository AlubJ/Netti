// Feather disable all

/// @ignore
function __NettiServerSendPingResponse(_socketID, _serverTime)
{
	var _buffer = buffer_create(1, buffer_grow, 1);
	
	NettiDataWriteBegin(_buffer, _NETTI_TYPE.PING_CLIENT, false);
	
	buffer_write(_buffer, buffer_f64, _serverTime);
	
	NettiDataWriteEnd(_buffer);
	
	NettiDataSend(_socketID, _buffer);
	
	buffer_delete(_buffer);
}